import 'dart:developer' as dev;

import 'package:equablocks/audio/sound_effect_player.dart';
import 'package:equablocks/audio/sound_files.dart';
import 'package:equablocks/audio/sound_on_score_recorder.dart';
import 'package:equablocks/block/math/math_single_block_component_factory.dart';
import 'package:equablocks/block/math/scoring/score_keeper.dart';
import 'package:equablocks/block/math/seed/generators/guided_compoundblock_model_generator.dart';
import 'package:equablocks/block/math/seed/next_block_planner.dart';
import 'package:equablocks/block/math/valid_equation_solution_strategy.dart';
import 'package:equablocks/block/model/single_block.dart';
import 'package:equablocks/grid/endless_game_grid_controller.dart';
import 'package:equablocks/grid/grid.dart';
import 'package:equablocks/grid/play_mode.dart';
import 'package:equablocks/grid/power_up_found_listener.dart';
import 'package:equablocks/grid/power_up_selected_listener.dart';
import 'package:equablocks/grid/power_up_used_listener.dart';
import 'package:equablocks/grid/queries/grid_content_holder.dart';
import 'package:equablocks/layout/footer/footer.dart';
import 'package:equablocks/layout/footer/power_up_found_animation.dart';
import 'package:equablocks/layout/footer/power_up_handler.dart';
import 'package:equablocks/layout/game_dimensions.dart';
import 'package:equablocks/layout/header/header.dart';
import 'package:equablocks/persistence/database_service.dart';
import 'package:equablocks/persistence/in_memory_database_service.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:equablocks/screens/gameover/game_over_hint.dart';
import 'package:equablocks/screens/gameover/game_over_listener.dart';
import 'package:equablocks/screens/stopgame/stop_game_dialog.dart';
import 'package:equablocks/screens/welcome/sky_background.dart';
import 'package:equablocks/streak/play_time_tracker.dart';
import 'package:equablocks/util/int_vector_2.dart';
import 'package:flame/components.dart';

class EndlessGame extends PositionComponent
    implements
        GameOverListener,
        PowerUpFoundListener,
        PowerUpSelectedListener,
        PowerUpUsedListener {
  /// How often the played time is saved while the game runs.
  static const Duration playTimeFlushInterval = Duration(seconds: 15);

  /// Called when the player confirmed to end the game.
  final void Function()? onQuit;

  final DatabaseService _databaseService;
  final ScoreKeeper _scoreKeeper;
  final SoundEffectPlayer _soundEffectPlayer;
  final Map<PowerUpType, double>? _powerUpFindChances;
  late final PlayTimeTracker _playTimeTracker = PlayTimeTracker(
    flushInterval: playTimeFlushInterval,
    onFlush: (playTime) => _databaseService.addPlayTime(
      GameModeName.endless,
      DateTime.now(),
      playTime,
    ),
  );
  late final Footer _footer;
  late final EndlessGameGridController _gridController;
  late final PowerUpHandler _powerUps = PowerUpHandler(
    footer: _footer,
    onPlayModeChanged: (mode) => _gridController.playMode = mode,
    soundEffectPlayer: _soundEffectPlayer,
  );

  EndlessGame({
    this.onQuit,
    DatabaseService? databaseService,
    ScoreKeeper? scoreKeeper,
    SoundEffectPlayer? soundEffectPlayer,
    this._powerUpFindChances,
  }) : _databaseService = databaseService ?? InMemoryDatabaseService(),
       _scoreKeeper = scoreKeeper ?? ScoreKeeper(),
       _soundEffectPlayer = soundEffectPlayer ?? SilentSoundEffectPlayer();

  final SkyBackground background = SkyBackground();

  StopGameDialog? _stopDialog;
  final GameDimensions _gameDimensions = GameDimensions(
    gridBlockCount: IntVector2.square(11),
  );
  final GridContentHolder _gridContentHolder = GridContentHolder();
  late final NextBlockPlanner _nextBlockPlanner = NextBlockPlanner(
    generator: GuidedCompoundblockModelGenerator(
      gridContent: _gridContentHolder.call,
    ),
  );

  @override
  void onMount() {
    super.onMount();
    add(background);

    final grid = Grid(
      blockCount: _gameDimensions.gridBlockCount,
      singleBlockComponentFactory: newComponentFromBlockModel,
      gridContentHolder: _gridContentHolder,
      controllerFactory: (gridModel, grid) =>
          _gridController = EndlessGameGridController(
            gridModel: gridModel,
            grid: grid,
            solutionStrategy: ValidEquationSolutionStrategy(),
            nextBlockPlanner: _nextBlockPlanner,
            singleBlockComponentFactory: newComponentFromBlockModel,
            scoreRecorder: SoundOnScoreRecorder(
              inner: _scoreKeeper,
              player: _soundEffectPlayer,
              fileName: SoundFiles.solvedEquation,
            ),
            gameOverListener: this,
            powerUpFoundListener: this,
            powerUpUsedListener: this,
            powerUpFindChances: _powerUpFindChances,
          ),
      size: _gameDimensions.sizeBlockBoard,
      position: Vector2(0, _gameDimensions.sizeHeader.y),
    );

    final header = Header(
      onConfirmPressed: () {
        if (grid.controller.placeCurrentBlock()) {
          _soundEffectPlayer.playSafely(SoundFiles.blockPlaced);
        }
      },
      onStopPressed: _askToStop,
      scoreKeeper: _scoreKeeper,
      nextBlockPlanner: _nextBlockPlanner,
      gridCellSize: _gameDimensions.gridCellSize,
      size: _gameDimensions.sizeHeader,
      position: Vector2.zero(),
    );
    add(header);

    _gridController.spawnOrigin = header.nextBlockDisplay;
    add(grid);
    _footer = Footer(
      size: _gameDimensions.sizeFooter,
      position: Vector2(
        0,
        gameDimensions.sizeHeader.y + gameDimensions.sizeBlockBoard.y,
      ),
      onPowerUpSelected: onPowerUpSelected,
    );
    add(_footer);
  }

  /// Lets the found power-up fly into the footer.
  @override
  void onPowerUpFound(PowerUpType type, Vector2 foundPositionAbsoluteCenter) {
    add(
      PowerUpFoundAnimation(
        type: type,
        foundPositionAbsoluteCenter: foundPositionAbsoluteCenter,
        targetButton: _footer.buttonFor(type),
        startCellSize: _gameDimensions.gridCellSize,
      ),
    );
  }

  PlayMode get playMode => _powerUps.playMode;

  @override
  void onPowerUpSelected(PowerUpType type) => _powerUps.onPowerUpSelected(type);

  @override
  void onPowerUpUsed(PowerUpType type) => _powerUps.onPowerUpUsed(type);

  void _askToStop() {
    if (_stopDialog != null) return;
    final dialog = StopGameDialog(
      size: size,
      // Quits only after saving, so the welcome screen shows the new score.
      onConfirm: () => Future.wait([
        _saveScore(),
        recordPlayTime(),
      ]).then((_) => onQuit?.call()),
      onCancel: _closeStopDialog,
    );
    _stopDialog = dialog;
    _playTimeTracker.paused = true;
    add(dialog);
  }

  void _closeStopDialog() {
    _stopDialog?.removeFromParent();
    _stopDialog = null;
    _playTimeTracker.paused = false;
  }

  @override
  void onGameOver() {
    _playTimeTracker.paused = true;
    recordPlayTime();
    _saveScore();
    add(GameOverHint(size: size));
  }

  /// Saves the time played so far for the daily streak.
  Future<void> recordPlayTime() => _playTimeTracker.flush();

  @override
  void update(double dt) {
    super.update(dt);
    _playTimeTracker.update(dt);
  }

  @override
  void onRemove() {
    recordPlayTime();
    super.onRemove();
  }

  /// Stores the reached score if it beats the highscore. A failing database
  /// must not disturb the game.
  Future<void> _saveScore() {
    return _databaseService
        .saveHighscoreIfHigher(GameModeName.endless, _scoreKeeper.total)
        .then<void>((_) {})
        .catchError((Object error) {
          dev.log('Could not save the score: $error');
        });
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    this.size = size;
    _gameDimensions.availableSize = size;
    background.size = size.clone();
  }

  GameDimensions get gameDimensions => _gameDimensions;

  ScoreKeeper get scoreKeeper => _scoreKeeper;

  /// The blocks that landed in the grid, indexed `[x][y]`.
  List<List<SingleBlock?>> get gridContent => _gridContentHolder.call();
}

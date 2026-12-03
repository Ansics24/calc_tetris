import 'dart:developer' as dev;

import 'package:equablocks/audio/music_player.dart';
import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/persistence/database_service.dart';
import 'package:equablocks/persistence/in_memory_database_service.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:equablocks/screens/welcome/game_mode_card.dart';
import 'package:equablocks/screens/welcome/mascot.dart';
import 'package:equablocks/streak/daily_streak_calculator.dart';
import 'package:equablocks/streak/daily_streak_config.dart';
import 'package:equablocks/theme/text_theme.dart';
import 'package:equablocks/theme/welcome_palette.dart';
import 'package:flutter/widgets.dart';

/// Start screen: name of the game on top (in front of the mascot), one card
/// per game mode below, all in front of a light sky.
class WelcomeScreen extends StatefulWidget {
  static const Key skyKey = Key('welcome-sky');
  static const String gameName = 'Equablocks';
  static const String musicFile = 'welcome.m4a';

  final GameTexts texts;
  final DatabaseService? databaseService;
  final MusicPlayer? musicPlayer;

  /// Tells the current time; replaceable for tests.
  final DateTime Function()? clock;
  final void Function()? onStartEndless;
  final void Function()? onStartTutorial;
  final void Function()? onShowCredits;

  const WelcomeScreen({
    super.key,
    required this.texts,
    this.databaseService,
    this.musicPlayer,
    this.clock,
    this.onStartEndless,
    this.onStartTutorial,
    this.onShowCredits,
  });

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  static const double _margin = 16;
  static const double _titleHeight = 140;
  static const double _gap = 16;
  static const double _mascotSize = _titleHeight * 1.6;

  /// Centers the mascot behind the title. Its feet reach behind the first
  /// card.
  static const double _mascotTop =
      _margin + _titleHeight / 2 - _mascotSize * 0.38;

  late final DatabaseService _databaseService =
      widget.databaseService ?? InMemoryDatabaseService();
  late final MusicPlayer _musicPlayer =
      widget.musicPlayer ?? SilentMusicPlayer();

  int _endlessHighScore = 0;
  int _endlessStreak = 0;

  GameTexts get _texts => widget.texts;

  @override
  void initState() {
    super.initState();
    _loadHighScores();
    _loadStreak();
    _playMusic();
  }

  @override
  void dispose() {
    _stopMusic();
    super.dispose();
  }

  /// Shows the stored high scores on the cards. A card keeps showing 0 if
  /// there is none or the database can not be read.
  Future<void> _loadHighScores() async {
    try {
      final endless = await _databaseService.loadGameMode(
        GameModeName.endless,
      );
      if (endless != null && mounted) {
        setState(() => _endlessHighScore = endless.highscore);
      }
    } catch (error) {
      dev.log('Could not load the high scores: $error');
    }
  }

  /// Shows the days in a row the endless game was played. A card keeps
  /// showing 0 if the database can not be read.
  Future<void> _loadStreak() async {
    try {
      final days = await _databaseService.loadPlayDays(GameModeName.endless);
      final streak = currentStreak(
        days: days,
        today: (widget.clock ?? DateTime.now)(),
        minimumPlayTime: dailyStreakMinimumPlayTime,
      );
      if (mounted) {
        setState(() => _endlessStreak = streak);
      }
    } catch (error) {
      dev.log('Could not load the streak: $error');
    }
  }

  /// Starts the endless music. Broken audio must not disturb the game.
  Future<void> _playMusic() async {
    try {
      await _musicPlayer.playLoop(WelcomeScreen.musicFile);
    } catch (error) {
      dev.log('Could not play the welcome music: $error');
    }
  }

  Future<void> _stopMusic() async {
    try {
      await _musicPlayer.stop();
    } catch (error) {
      dev.log('Could not stop the welcome music: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      key: WelcomeScreen.skyKey,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [WelcomePalette.skyTop, WelcomePalette.skyBottom],
        ),
      ),
      child: SizedBox.expand(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              const Positioned(
                top: _mascotTop,
                left: 0,
                right: 0,
                child: Center(child: Mascot(size: _mascotSize)),
              ),
              _content(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content() {
    return Padding(
      padding: const EdgeInsets.all(_margin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: _titleHeight),
            child: Center(heightFactor: 1, child: _title()),
          ),
          const SizedBox(height: _gap),
          GameModeCard(
            title: _texts.endlessTitle,
            description: _texts.endlessDescription,
            highScore: _texts.formatNumber(_endlessHighScore),
            highScoreLabel: _texts.highScoreLabel,
            streakDays: _texts.formatNumber(_endlessStreak),
            streakLabel: _texts.streakLabel(_endlessStreak),
            imageName: 'trophy.png',
            onTap: widget.onStartEndless,
            secondaryLabel: _texts.tutorialButton,
            onSecondaryTap: widget.onStartTutorial,
          ),
          const SizedBox(height: _gap),
          Center(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onShowCredits,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  _texts.creditsLabel,
                  style: textTheme.labelLarge!.copyWith(
                    inherit: false,
                    color: WelcomePalette.cardText,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _title() => Text(
    WelcomeScreen.gameName,
    textAlign: TextAlign.center,
    style: textTheme.displayLarge!.copyWith(
      inherit: false,
      fontSize: 46,
      color: WelcomePalette.cardTitle,
      shadows: const [Shadow(color: WelcomePalette.cardFill, blurRadius: 8)],
    ),
  );
}

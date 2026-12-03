import 'dart:async';

import 'package:equablocks/audio/music_player.dart';
import 'package:equablocks/audio/sound_effect_player.dart';
import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/game_texts_scope.dart';
import 'package:equablocks/l10n/resolve_game_texts.dart';
import 'package:equablocks/persistence/database_service.dart';
import 'package:equablocks/persistence/in_memory_database_service.dart';
import 'package:equablocks/screens/endless/endless_game.dart';
import 'package:equablocks/screens/tutorial/tutorial_game.dart';
import 'package:equablocks/screens/welcome/welcome_screen.dart';
import 'package:equablocks/theme/welcome_palette.dart';
import 'package:flame/game.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show showLicensePage;
import 'package:flutter/painting.dart';
import 'package:flutter/widgets.dart' show WidgetsFlutterBinding;

class EquablocksGame extends FlameGame implements GameTextsScope {
  static const String welcomeRoute = 'welcome';
  static const String endlessRoute = 'endless';
  static const String tutorialRoute = 'tutorial';

  static const List<Color> _welcomeSurround = [
    WelcomePalette.skyTop,
    WelcomePalette.skyBottom,
  ];
  static const List<Color> _endlessSurround = _welcomeSurround;
  static const List<Color> _tutorialSurround = _welcomeSurround;

  /// Colors (top to bottom) for the area around the game, e.g. behind camera
  /// cutouts and system bars. Follows the current route.
  final ValueNotifier<List<Color>> surroundColors = ValueNotifier(
    _welcomeSurround,
  );

  final DatabaseService _databaseService;
  final MusicPlayer _musicPlayer;
  final SoundEffectPlayer _soundEffectPlayer;

  /// The texts in the language of the device, offered to all components.
  @override
  final GameTexts texts;

  EquablocksGame({
    DatabaseService? databaseService,
    MusicPlayer? musicPlayer,
    SoundEffectPlayer? soundEffectPlayer,
    GameTexts? texts,
  }) : texts =
           texts ??
           resolveGameTexts(
             WidgetsFlutterBinding.ensureInitialized()
                 .platformDispatcher
                 .locales,
           ),
       _databaseService = databaseService ?? InMemoryDatabaseService(),
       _musicPlayer = musicPlayer ?? SilentMusicPlayer(),
       _soundEffectPlayer = soundEffectPlayer ?? SilentSoundEffectPlayer();

  late final RouterComponent router = RouterComponent(
    initialRoute: welcomeRoute,
    routes: {
      welcomeRoute: OverlayRoute(
        (context, game) => WelcomeScreen(
          texts: texts,
          databaseService: _databaseService,
          musicPlayer: _musicPlayer,
          onStartEndless: () {
            surroundColors.value = _endlessSurround;
            router.pushReplacementNamed(endlessRoute);
          },
          onStartTutorial: () {
            surroundColors.value = _tutorialSurround;
            router.pushReplacementNamed(tutorialRoute);
          },
          onShowCredits: () => showLicensePage(
            context: context,
            applicationName: WelcomeScreen.gameName,
          ),
        ),
      ),
      endlessRoute: Route(
        () => EndlessGame(
          databaseService: _databaseService,
          soundEffectPlayer: _soundEffectPlayer,
          onQuit: () {
            surroundColors.value = _welcomeSurround;
            router.pushReplacementNamed(welcomeRoute);
          },
        ),
        maintainState: false,
      ),
      tutorialRoute: Route(
        () => TutorialGame(
          soundEffectPlayer: _soundEffectPlayer,
          onQuit: () {
            surroundColors.value = _welcomeSurround;
            router.pushReplacementNamed(welcomeRoute);
          },
        ),
        maintainState: false,
      ),
    },
  );

  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();
    await add(router);
  }
}

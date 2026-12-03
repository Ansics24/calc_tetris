import 'package:equablocks/equablocks_game.dart';
import 'package:equablocks/l10n/resolve_game_texts.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// Root widget: hosts the game inside the safe area of the device, so camera
/// cutouts and system bars never cover the game. The area around the game
/// takes the colors the game asks for.
class EquablocksApp extends StatelessWidget {
  static const Key surroundKey = Key('equablocks-surround');

  final EquablocksGame game;

  EquablocksApp({super.key, EquablocksGame? game})
    : game = game ?? EquablocksGame();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      supportedLocales: supportedGameLocales,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: ValueListenableBuilder<List<Color>>(
        valueListenable: game.surroundColors,
        builder: (context, colors, child) => DecoratedBox(
          key: surroundKey,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: colors,
            ),
          ),
          child: child,
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(child: GameWidget(game: game)),
        ),
      ),
    );
  }
}

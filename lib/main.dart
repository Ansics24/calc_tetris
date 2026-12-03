import 'package:equablocks/audio/flame_music_player.dart';
import 'package:equablocks/audio/flame_sound_effect_player.dart';
import 'package:equablocks/equablocks_app.dart';
import 'package:equablocks/equablocks_game.dart';
import 'package:equablocks/persistence/sqlite_database_service.dart';
import 'package:equablocks/portrait_lock.dart';
import 'package:equablocks/screens/credits/credit_licenses.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await lockToPortrait();
  final game = EquablocksGame(
    databaseService: SqliteDatabaseService(),
    musicPlayer: FlameMusicPlayer(),
    soundEffectPlayer: FlameSoundEffectPlayer(),
  );
  registerCreditLicenses(game.texts);
  runApp(EquablocksApp(game: game));
}

import 'package:equablocks/persistence/model/game_mode.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:equablocks/persistence/model/play_day.dart';

/// The single entry point of the game for reading and writing persistent data.
abstract interface class DatabaseService {
  /// Returns the stored highscore of the game mode, or null if there is none.
  Future<GameMode?> loadGameMode(GameModeName name);

  /// Stores [score] as the highscore of the game mode, but only if it is
  /// higher than the stored one. A score of 0 is never stored. Returns true if
  /// the score was stored. Throws an [ArgumentError] for a negative [score].
  Future<bool> saveHighscoreIfHigher(GameModeName name, int score);

  /// Adds [playTime] to the time the game mode was played on the calendar day
  /// of [day]. A play time of zero is not stored. Throws an [ArgumentError]
  /// for a negative [playTime].
  Future<void> addPlayTime(GameModeName name, DateTime day, Duration playTime);

  /// Returns all days the game mode was played, oldest first.
  Future<List<PlayDay>> loadPlayDays(GameModeName name);
}

/// SQL statements for the entity `PlayDay`.
abstract final class PlayDaySql {
  static const String tableName = 'play_day';

  /// Executed when the database is opened. Does nothing for an existing table.
  static const String createTable =
      '''
CREATE TABLE IF NOT EXISTS $tableName (
  game_mode TEXT NOT NULL,
  day TEXT NOT NULL,
  play_millis INTEGER NOT NULL,
  PRIMARY KEY (game_mode, day)
)''';

  /// Update scripts for changes of the entity, to be executed in order when
  /// the database is opened. There are none yet, as the database is at v1.0.0.
  static const List<String> updates = [];
}

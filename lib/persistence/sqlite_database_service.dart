import 'package:equablocks/persistence/database_service.dart';
import 'package:equablocks/persistence/model/game_mode.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:equablocks/persistence/model/play_day.dart';
import 'package:equablocks/persistence/sql/game_mode.sql.dart';
import 'package:equablocks/persistence/sql/play_day.sql.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart'
    show
        Database,
        DatabaseExecutor,
        DatabaseFactory,
        OpenDatabaseOptions,
        ConflictAlgorithm,
        databaseFactorySqflitePlugin;

/// Keeps the data in a SQLite database. It is opened on first use.
class SqliteDatabaseService implements DatabaseService {
  static const String _fileName = 'equablocks.db';
  static const int _version = 1;

  final DatabaseFactory _factory;
  final String? _path;
  Future<Database>? _database;

  SqliteDatabaseService({DatabaseFactory? databaseFactory, this._path})
    : _factory = databaseFactory ?? databaseFactorySqflitePlugin;

  Future<Database> _open() async {
    final path = _path ?? p.join(await _factory.getDatabasesPath(), _fileName);
    return _factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: _version,
        // Creates the table of a new file; does nothing for existing tables.
        onOpen: (db) async {
          await db.execute(GameModeSql.createTable);
          for (final update in GameModeSql.updates) {
            await db.execute(update);
          }
          await db.execute(PlayDaySql.createTable);
          for (final update in PlayDaySql.updates) {
            await db.execute(update);
          }
        },
      ),
    );
  }

  Future<Database> get _db => _database ??= _open();

  Future<void> close() async {
    final database = _database;
    _database = null;
    await (await database)?.close();
  }

  @override
  Future<GameMode?> loadGameMode(GameModeName name) async {
    final db = await _db;
    return _read(db, name);
  }

  @override
  Future<bool> saveHighscoreIfHigher(GameModeName name, int score) async {
    if (score < 0) {
      throw ArgumentError.value(score, 'score', 'must not be negative');
    }
    if (score == 0) {
      return false;
    }
    final db = await _db;
    return db.transaction((txn) async {
      final stored = await _read(txn, name);
      if (stored != null && score <= stored.highscore) {
        return false;
      }
      await txn.insert(GameModeSql.tableName, {
        'name': name.value,
        'highscore': score,
        'achieved_at': DateTime.now().toIso8601String(),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      return true;
    });
  }

  @override
  Future<void> addPlayTime(
    GameModeName name,
    DateTime day,
    Duration playTime,
  ) async {
    if (playTime.isNegative) {
      throw ArgumentError.value(playTime, 'playTime', 'must not be negative');
    }
    if (playTime == Duration.zero) {
      return;
    }
    final db = await _db;
    await db.transaction((txn) async {
      final key = _dayKey(day);
      final updated = await txn.rawUpdate(
        'UPDATE ${PlayDaySql.tableName} '
        'SET play_millis = play_millis + ? WHERE game_mode = ? AND day = ?',
        [playTime.inMilliseconds, name.value, key],
      );
      if (updated == 0) {
        await txn.insert(PlayDaySql.tableName, {
          'game_mode': name.value,
          'day': key,
          'play_millis': playTime.inMilliseconds,
        });
      }
    });
  }

  @override
  Future<List<PlayDay>> loadPlayDays(GameModeName name) async {
    final db = await _db;
    final rows = await db.query(
      PlayDaySql.tableName,
      where: 'game_mode = ?',
      whereArgs: [name.value],
      orderBy: 'day',
    );
    return [
      for (final row in rows)
        PlayDay(
          day: DateTime.parse(row['day'] as String),
          playTime: Duration(milliseconds: row['play_millis'] as int),
        ),
    ];
  }

  /// `yyyy-MM-dd`, which sorts like the dates.
  String _dayKey(DateTime day) =>
      '${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';

  Future<GameMode?> _read(DatabaseExecutor executor, GameModeName name) async {
    final rows = await executor.query(
      GameModeSql.tableName,
      where: 'name = ?',
      whereArgs: [name.value],
    );
    if (rows.isEmpty) {
      return null;
    }
    final row = rows.single;
    return GameMode(
      name: row['name'] as String,
      highscore: row['highscore'] as int,
      achievedAt: DateTime.parse(row['achieved_at'] as String),
    );
  }
}

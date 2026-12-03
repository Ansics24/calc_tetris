import 'package:equablocks/persistence/database_service.dart';
import 'package:equablocks/persistence/model/game_mode.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:equablocks/persistence/model/play_day.dart';

/// Keeps the data only for the lifetime of the app.
class InMemoryDatabaseService implements DatabaseService {
  final Map<String, GameMode> _gameModes = {};
  final Map<String, Map<DateTime, Duration>> _playTimes = {};

  @override
  Future<GameMode?> loadGameMode(GameModeName name) async =>
      _gameModes[name.value];

  @override
  Future<bool> saveHighscoreIfHigher(GameModeName name, int score) async {
    if (score < 0) {
      throw ArgumentError.value(score, 'score', 'must not be negative');
    }
    final stored = _gameModes[name.value];
    if (score == 0 || (stored != null && score <= stored.highscore)) {
      return false;
    }
    _gameModes[name.value] = GameMode(
      name: name.value,
      highscore: score,
      achievedAt: DateTime.now(),
    );
    return true;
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
    final date = DateTime(day.year, day.month, day.day);
    final days = _playTimes.putIfAbsent(name.value, () => {});
    days[date] = (days[date] ?? Duration.zero) + playTime;
  }

  @override
  Future<List<PlayDay>> loadPlayDays(GameModeName name) async {
    final days = _playTimes[name.value] ?? const <DateTime, Duration>{};
    return [
      for (final date in days.keys.toList()..sort())
        PlayDay(day: date, playTime: days[date]!),
    ];
  }
}

import 'package:equablocks/persistence/in_memory_database_service.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:equablocks/screens/endless/endless_game.dart';
import 'package:flame/components.dart';
import 'package:test/test.dart';

Future<Duration> _recordedPlayTime(InMemoryDatabaseService service) async {
  final days = await service.loadPlayDays(GameModeName.endless);
  return days.fold<Duration>(Duration.zero, (sum, day) => sum + day.playTime);
}

EndlessGame _game(InMemoryDatabaseService service) =>
    EndlessGame(databaseService: service)..onGameResize(Vector2(400, 800));

void main() {
  group('recording the play time', () {
    test('records the played time when the game is over', () async {
      final service = InMemoryDatabaseService();
      final game = _game(service);

      game.update(4);
      game.onGameOver();

      expect(await _recordedPlayTime(service), const Duration(seconds: 4));
    });

    test('records the played time when the player ends the game', () async {
      final service = InMemoryDatabaseService();
      final game = _game(service);

      game.update(7);
      await game.recordPlayTime();

      expect(await _recordedPlayTime(service), const Duration(seconds: 7));
    });

    test('records the time in between after the flush interval', () async {
      final service = InMemoryDatabaseService();
      final game = _game(service);

      game.update(EndlessGame.playTimeFlushInterval.inSeconds + 1);

      expect(
        await _recordedPlayTime(service),
        EndlessGame.playTimeFlushInterval + const Duration(seconds: 1),
      );
    });

    test('does not count the time after the game is over', () async {
      final service = InMemoryDatabaseService();
      final game = _game(service);

      game.update(3);
      game.onGameOver();
      game.update(60);
      await game.recordPlayTime();

      expect(await _recordedPlayTime(service), const Duration(seconds: 3));
    });

    test('records nothing without played time', () async {
      final service = InMemoryDatabaseService();
      final game = _game(service);

      game.onGameOver();

      expect(await service.loadPlayDays(GameModeName.endless), isEmpty);
    });
  });
}

import 'package:equablocks/persistence/database_service.dart';
import 'package:equablocks/persistence/in_memory_database_service.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:test/test.dart';

import 'database_service_contract.dart';
import 'play_time_contract.dart';

void main() {
  databaseServiceContract(() async => InMemoryDatabaseService());
  playTimeContract(() async => InMemoryDatabaseService());

  test('can be used as DatabaseService', () {
    final DatabaseService service = InMemoryDatabaseService();

    expect(service, isA<DatabaseService>());
  });

  test('two instances do not share their data', () async {
    final first = InMemoryDatabaseService();
    final second = InMemoryDatabaseService();

    await first.saveHighscoreIfHigher(GameModeName.endless, 50);

    expect(await second.loadGameMode(GameModeName.endless), isNull);
  });
}

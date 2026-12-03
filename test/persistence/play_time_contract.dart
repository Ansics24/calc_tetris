import 'package:equablocks/persistence/database_service.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:test/test.dart';

/// Behaviour every [DatabaseService] has to show for the played time per day,
/// independent of where it keeps its data.
void playTimeContract(Future<DatabaseService> Function() create) {
  late DatabaseService service;

  setUp(() async {
    service = await create();
  });

  final day = DateTime(2026, 12, 3);

  test('has no play days before anything was added', () async {
    expect(await service.loadPlayDays(GameModeName.endless), isEmpty);
  });

  test('stores the play time of a day', () async {
    await service.addPlayTime(
      GameModeName.endless,
      day,
      const Duration(seconds: 90),
    );

    final days = await service.loadPlayDays(GameModeName.endless);
    expect(days, hasLength(1));
    expect(days.single.day, day);
    expect(days.single.playTime, const Duration(seconds: 90));
  });

  test('adds up the play time of the same day', () async {
    await service.addPlayTime(
      GameModeName.endless,
      day,
      const Duration(seconds: 90),
    );
    await service.addPlayTime(
      GameModeName.endless,
      day,
      const Duration(seconds: 45),
    );

    final days = await service.loadPlayDays(GameModeName.endless);
    expect(days.single.playTime, const Duration(seconds: 135));
  });

  test('ignores the time of day when assigning the day', () async {
    await service.addPlayTime(
      GameModeName.endless,
      DateTime(2026, 12, 3, 8, 15),
      const Duration(seconds: 30),
    );
    await service.addPlayTime(
      GameModeName.endless,
      DateTime(2026, 12, 3, 23, 50),
      const Duration(seconds: 30),
    );

    final days = await service.loadPlayDays(GameModeName.endless);
    expect(days, hasLength(1));
    expect(days.single.day, day);
    expect(days.single.playTime, const Duration(seconds: 60));
  });

  test('keeps different days apart', () async {
    await service.addPlayTime(
      GameModeName.endless,
      day,
      const Duration(seconds: 30),
    );
    await service.addPlayTime(
      GameModeName.endless,
      day.add(const Duration(days: 1)),
      const Duration(seconds: 50),
    );

    final days = await service.loadPlayDays(GameModeName.endless);
    expect(days.map((d) => d.playTime), [
      const Duration(seconds: 30),
      const Duration(seconds: 50),
    ]);
  });

  test('does not store a play time of zero', () async {
    await service.addPlayTime(GameModeName.endless, day, Duration.zero);

    expect(await service.loadPlayDays(GameModeName.endless), isEmpty);
  });

  test('rejects a negative play time', () async {
    expect(
      () => service.addPlayTime(
        GameModeName.endless,
        day,
        const Duration(seconds: -1),
      ),
      throwsArgumentError,
    );
  });
}

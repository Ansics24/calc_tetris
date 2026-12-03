import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/resolve_game_texts.dart';
import 'package:equablocks/persistence/in_memory_database_service.dart';
import 'package:equablocks/persistence/model/game_mode_name.dart';
import 'package:equablocks/screens/welcome/game_mode_card.dart';
import 'package:equablocks/screens/welcome/welcome_screen.dart';
import 'package:equablocks/streak/daily_streak_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/load_game_font.dart';

final GameTexts _german = resolveGameTexts([const Locale('de')]);

Future<void> _pumpScreen(
  WidgetTester tester,
  InMemoryDatabaseService database, {
  DateTime? today,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(400, 800);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: WelcomeScreen(
          texts: _german,
          databaseService: database,
          clock: today == null ? null : () => today,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _play(
  InMemoryDatabaseService database,
  DateTime day, [
  Duration? playTime,
]) => database.addPlayTime(
  GameModeName.endless,
  day,
  playTime ?? dailyStreakMinimumPlayTime,
);

void main() {
  setUpAll(loadGameFont);

  final today = DateTime(2026, 12, 3, 12);

  testWidgets('shows a streak of 0 days without any play', (tester) async {
    await _pumpScreen(tester, InMemoryDatabaseService(), today: today);

    expect(
      find.descendant(
        of: find.byKey(GameModeCard.streakKey),
        matching: find.text('0'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('shows the consecutive days played', (tester) async {
    final database = InMemoryDatabaseService();
    await _play(database, DateTime(2026, 12, 3));
    await _play(database, DateTime(2026, 12, 2));
    await _play(database, DateTime(2026, 12, 1));

    await _pumpScreen(tester, database, today: today);

    expect(
      find.descendant(
        of: find.byKey(GameModeCard.streakKey),
        matching: find.text('3'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('does not count days below the minimum play time', (
    tester,
  ) async {
    final database = InMemoryDatabaseService();
    await _play(database, DateTime(2026, 12, 3));
    await _play(
      database,
      DateTime(2026, 12, 2),
      dailyStreakMinimumPlayTime - const Duration(seconds: 1),
    );

    await _pumpScreen(tester, database, today: today);

    expect(
      find.descendant(
        of: find.byKey(GameModeCard.streakKey),
        matching: find.text('1'),
      ),
      findsOneWidget,
    );
  });
}

import 'package:equablocks/screens/welcome/game_mode_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/load_game_font.dart';

Future<void> _pumpCard(
  WidgetTester tester, {
  String? streakDays,
  String streakLabel = 'Tage in Folge',
}) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: 360,
          child: GameModeCard(
            title: 'Endlosspiel',
            description: 'Lorem ipsum',
            highScore: '0',
            highScoreLabel: 'Höchstpunktzahl',
            streakDays: streakDays,
            streakLabel: streakLabel,
          ),
        ),
      ),
    ),
  ),
);

void main() {
  setUpAll(loadGameFont);

  testWidgets('shows no streak area without streak days', (tester) async {
    await _pumpCard(tester);

    expect(find.byKey(GameModeCard.streakKey), findsNothing);
  });

  testWidgets('shows the streak days with their label', (tester) async {
    await _pumpCard(tester, streakDays: '5');

    expect(find.byKey(GameModeCard.streakKey), findsOneWidget);
    expect(find.text('5'), findsOneWidget);
    expect(find.text('Tage in Folge'), findsOneWidget);
  });

  testWidgets('shows the streak area inside the card', (tester) async {
    await _pumpCard(tester, streakDays: '5');

    final card = tester.getRect(find.byType(GameModeCard));
    final streak = tester.getRect(find.byKey(GameModeCard.streakKey));
    expect(card.contains(streak.topLeft), isTrue);
    expect(card.contains(streak.bottomRight), isTrue);
  });

  testWidgets('does not overflow on a narrow screen', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);

    await _pumpCard(tester, streakDays: '123');

    expect(tester.takeException(), isNull);
  });
}

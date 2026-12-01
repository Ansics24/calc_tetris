import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic_blocks/screens/welcome/welcome_screen.dart';

import '../../support/load_game_font.dart';

Future<void> _pumpScreen(
  WidgetTester tester, {
  void Function()? onShowCredits,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(400, 800);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: WelcomeScreen(onShowCredits: onShowCredits)),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(loadGameFont);

  testWidgets('offers a credits button below the card', (tester) async {
    await _pumpScreen(tester);

    expect(find.text(WelcomeScreen.creditsLabel), findsOneWidget);
    expect(WelcomeScreen.creditsLabel, 'Lizenzen');
  });

  testWidgets('calls onShowCredits when the credits button is tapped', (
    tester,
  ) async {
    var shown = 0;
    await _pumpScreen(tester, onShowCredits: () => shown++);

    await tester.ensureVisible(find.text(WelcomeScreen.creditsLabel));
    await tester.tap(find.text(WelcomeScreen.creditsLabel));

    expect(shown, 1);
  });
}

import 'package:equablocks/l10n/resolve_game_texts.dart';
import 'package:equablocks/screens/welcome/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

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
      home: Scaffold(
        body: WelcomeScreen(
          texts: resolveGameTexts([const Locale('de')]),
          onShowCredits: onShowCredits,
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(loadGameFont);

  testWidgets('offers a credits button below the card', (tester) async {
    await _pumpScreen(tester);

    expect(find.text('Lizenzen'), findsOneWidget);
  });

  testWidgets('calls onShowCredits when the credits button is tapped', (
    tester,
  ) async {
    var shown = 0;
    await _pumpScreen(tester, onShowCredits: () => shown++);

    await tester.ensureVisible(find.text('Lizenzen'));
    await tester.tap(find.text('Lizenzen'));

    expect(shown, 1);
  });
}

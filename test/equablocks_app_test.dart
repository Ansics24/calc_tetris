import 'package:equablocks/equablocks_app.dart';
import 'package:equablocks/equablocks_game.dart';
import 'package:equablocks/l10n/resolve_game_texts.dart';
import 'package:equablocks/screens/credits/credit_licenses.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart'
    show LicensePage, MaterialApp, MaterialLocalizations;
import 'package:flutter/foundation.dart' show LicenseRegistry;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('keeps the game out of the safe area of the device', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    tester.view.padding = const FakeViewPadding(
      top: 40,
      bottom: 30,
      left: 10,
      right: 20,
    );
    tester.view.viewPadding = tester.view.padding;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(EquablocksApp(game: EquablocksGame()));
    await tester.pump();
    await tester.pump();

    final rect = tester.getRect(find.byType(GameWidget<EquablocksGame>));
    expect(rect.top, 40);
    expect(rect.bottom, 800 - 30);
    expect(rect.left, 10);
    expect(rect.right, 400 - 20);

    // let delayed text redraw timers run out
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('shows the licenses in german when the credits link is tapped', (
    tester,
  ) async {
    registerCreditLicenses(resolveGameTexts([const Locale('de')]));
    addTearDown(LicenseRegistry.reset);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(EquablocksApp(game: EquablocksGame()));
    await tester.pump();
    await tester.pump();

    final link = find.text('Lizenzen');
    await tester.ensureVisible(link);
    await tester.tap(link);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    final page = find.byType(LicensePage);
    expect(page, findsOneWidget);
    final localizations = MaterialLocalizations.of(tester.element(page));
    expect(localizations.licensesPageTitle, 'Lizenzen');
    expect(find.text('Puzzle Menu'), findsOneWidget);
  });

  testWidgets('follows the language of the device for german and english', (
    tester,
  ) async {
    await tester.pumpWidget(EquablocksApp(game: EquablocksGame()));
    await tester.pump();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.locale, isNull);
    expect(
      app.supportedLocales.map((l) => l.languageCode),
      containsAll(['de', 'en']),
    );

    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('shows the licenses in english on an english device', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    registerCreditLicenses(resolveGameTexts([const Locale('en')]));
    addTearDown(LicenseRegistry.reset);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(EquablocksApp(game: EquablocksGame()));
    await tester.pump();
    await tester.pump();

    final link = find.text('Licenses');
    await tester.ensureVisible(link);
    await tester.tap(link);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    final page = find.byType(LicensePage);
    expect(page, findsOneWidget);
    final localizations = MaterialLocalizations.of(tester.element(page));
    expect(localizations.licensesPageTitle, 'Licenses');
  });

  testWidgets('starts its own game when none is given', (tester) async {
    await tester.pumpWidget(EquablocksApp());
    await tester.pump();
    await tester.pump();

    expect(find.byType(GameWidget<EquablocksGame>), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('paints the area around the game in the colors of the game', (
    tester,
  ) async {
    final game = EquablocksGame();
    await tester.pumpWidget(EquablocksApp(game: game));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(_surroundGradientColors(tester), game.surroundColors.value);

    game.surroundColors.value = const [Color(0xFFFF0000), Color(0xFF0000FF)];
    await tester.pump();

    expect(_surroundGradientColors(tester), [
      const Color(0xFFFF0000),
      const Color(0xFF0000FF),
    ]);

    await tester.pump(const Duration(seconds: 1));
  });
}

List<Color>? _surroundGradientColors(WidgetTester tester) {
  final surround = tester.widget<DecoratedBox>(
    find.byKey(EquablocksApp.surroundKey),
  );
  final decoration = surround.decoration as BoxDecoration;
  return (decoration.gradient as LinearGradient?)?.colors;
}

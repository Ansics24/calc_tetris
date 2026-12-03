import 'package:equablocks/l10n/resolve_game_texts.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('supports german and english', () {
    expect(
      supportedGameLocales.map((l) => l.languageCode),
      containsAll(['de', 'en']),
    );
  });

  test('uses german for a german device', () {
    expect(resolveGameTexts([const Locale('de')]).gameOver, 'Spiel vorbei!');
  });

  test('uses german for a regional german variant, e.g. Austria', () {
    expect(
      resolveGameTexts([const Locale('de', 'AT')]).gameOver,
      'Spiel vorbei!',
    );
  });

  test('uses english for an english device', () {
    expect(resolveGameTexts([const Locale('en', 'US')]).gameOver, 'Game over!');
  });

  test('falls back to english for an unsupported language', () {
    expect(resolveGameTexts([const Locale('fr')]).gameOver, 'Game over!');
  });

  test('falls back to english when the device names no language', () {
    expect(resolveGameTexts(const []).gameOver, 'Game over!');
  });

  test('uses the first supported language the player prefers', () {
    expect(
      resolveGameTexts([const Locale('fr'), const Locale('de')]).gameOver,
      'Spiel vorbei!',
    );
  });

  test('formats numbers the german way for german', () {
    expect(
      resolveGameTexts([const Locale('de')]).formatNumber(12540),
      '12.540',
    );
  });

  test('formats numbers the english way for english', () {
    expect(
      resolveGameTexts([const Locale('en')]).formatNumber(12540),
      '12,540',
    );
  });
}

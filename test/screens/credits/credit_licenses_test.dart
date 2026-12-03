import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/resolve_game_texts.dart';
import 'package:equablocks/screens/credits/credit.dart';
import 'package:equablocks/screens/credits/credit_licenses.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

String _text(LicenseEntry entry) =>
    entry.paragraphs.map((paragraph) => paragraph.text).join('\n');

final GameTexts _german = resolveGameTexts([const Locale('de')]);
final GameTexts _english = resolveGameTexts([const Locale('en')]);

Future<String> _textOf(String title, GameTexts texts) async {
  final entries = await creditLicenses(rootBundle, texts).toList();
  return _text(entries.firstWhere((entry) => entry.packages.single == title));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('credit licenses', () {
    final credits = creditsFor(_german);
    late List<LicenseEntry> entries;

    setUp(() async {
      entries = await creditLicenses(rootBundle, _german).toList();
    });

    test('has one entry per credit, named after the work', () {
      expect(entries.map((entry) => entry.packages.single), [
        for (final credit in credits) credit.title,
      ]);
    });

    test('tells author, license, usage and source of every work', () {
      for (final credit in credits) {
        final entry = entries.firstWhere(
          (entry) => entry.packages.single == credit.title,
        );
        final text = _text(entry);
        expect(text, contains(credit.author), reason: credit.title);
        expect(text, contains(credit.license), reason: credit.title);
        expect(text, contains(credit.usage), reason: credit.title);
        expect(text, contains(credit.sourceUrl), reason: credit.title);
        expect(text, contains(credit.licenseUrl), reason: credit.title);
        final changes = credit.changes;
        if (changes != null) {
          expect(text, contains(changes), reason: credit.title);
        }
      }
    });

    test('contains the full font license of Fredoka', () {
      final fredoka = entries.firstWhere(
        (entry) => entry.packages.single == 'Fredoka',
      );

      expect(_text(fredoka), contains('SIL OPEN FONT LICENSE Version 1.1'));
    });

    test('registers the entries in the license registry', () async {
      registerCreditLicenses(_german);
      addTearDown(LicenseRegistry.reset);

      final registered = await LicenseRegistry.licenses.toList();

      expect(
        registered.expand((entry) => entry.packages),
        containsAll([for (final credit in credits) credit.title]),
      );
    });
  });

  group('language of the credit licenses', () {
    test('is german for german texts', () async {
      final text = await _textOf('Cork', _german);

      expect(text, contains('Klang bei platziertem Block'));
      expect(text, contains('Urheber: Blender Foundation (Yo Frankie!)'));
      expect(
        text,
        contains(
          'Lizenz: CC BY 3.0 (https://creativecommons.org/licenses/by/3.0/)',
        ),
      );
      expect(text, contains('Quelle: https://opengameart.org/content/cork'));
      expect(text, contains('Änderungen: Format in m4a konvertiert'));
    });

    test('is english for english texts', () async {
      final text = await _textOf('Cork', _english);

      expect(text, contains('Sound of a placed block'));
      expect(text, contains('Author: Blender Foundation (Yo Frankie!)'));
      expect(
        text,
        contains(
          'License: CC BY 3.0 (https://creativecommons.org/licenses/by/3.0/)',
        ),
      );
      expect(text, contains('Source: https://opengameart.org/content/cork'));
      expect(text, contains('Changes: Converted to m4a format'));
    });
  });
}

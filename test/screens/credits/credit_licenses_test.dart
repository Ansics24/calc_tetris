import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic_blocks/screens/credits/credit.dart';
import 'package:magic_blocks/screens/credits/credit_licenses.dart';

String _text(LicenseEntry entry) =>
    entry.paragraphs.map((paragraph) => paragraph.text).join('\n');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('credit licenses', () {
    late List<LicenseEntry> entries;

    setUp(() async {
      entries = await creditLicenses(rootBundle).toList();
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
      registerCreditLicenses();

      final registered = await LicenseRegistry.licenses.toList();

      expect(
        registered.expand((entry) => entry.packages),
        containsAll([for (final credit in credits) credit.title]),
      );
    });
  });
}

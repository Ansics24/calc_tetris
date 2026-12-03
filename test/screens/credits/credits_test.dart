import 'package:equablocks/screens/credits/credit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_game_texts.dart';

void main() {
  final credits = creditsFor(FakeGameTexts());

  group('credits list', () {
    test('names every used third party work', () {
      expect(credits.map((credit) => credit.title), [
        'Fredoka',
        'Puzzle Menu',
        'Correct Bell',
        'Cork',
        'Light Machine Gun',
      ]);
    });

    test('tells author, license and source for every work', () {
      for (final credit in credits) {
        expect(credit.author, isNotEmpty, reason: credit.title);
        expect(credit.license, isNotEmpty, reason: credit.title);
        expect(credit.usage, isNotEmpty, reason: credit.title);
        expect(Uri.parse(credit.sourceUrl).hasScheme, isTrue);
      }
    });

    test('tells the usage of every work in the language of the player', () {
      expect(credits.map((credit) => credit.usage), [
        'creditUsageFont',
        'creditUsageWelcomeMusic',
        'creditUsageSolvedSound',
        'creditUsagePlacedSound',
        'creditUsageCannonSound',
      ]);
    });

    test('names the license of each work', () {
      final licenses = {
        for (final credit in credits) credit.title: credit.license,
      };
      expect(licenses['Fredoka'], 'SIL Open Font License 1.1');
      expect(licenses['Puzzle Menu'], 'CC BY 4.0');
      expect(licenses['Correct Bell'], 'CC0 1.0');
      expect(licenses['Cork'], 'CC BY 3.0');
      expect(licenses['Light Machine Gun'], 'CC BY 4.0');
    });

    test('links to the pages the works were taken from', () {
      final urls = {
        for (final credit in credits) credit.title: credit.sourceUrl,
      };
      expect(
        urls['Puzzle Menu'],
        'https://opengameart.org/content/puzzle-menu',
      );
      expect(
        urls['Correct Bell'],
        'https://opengameart.org/content/correct-bell',
      );
      expect(urls['Cork'], 'https://opengameart.org/content/cork');
      expect(
        urls['Light Machine Gun'],
        'https://opengameart.org/content/light-machine-gun',
      );
    });
  });

  group('license links and changes', () {
    Credit credit(String title) =>
        credits.firstWhere((credit) => credit.title == title);

    test('links to the license text of every work', () {
      expect(
        credit('Fredoka').licenseUrl,
        'https://openfontlicense.org/open-font-license-official-text/',
      );
      expect(
        credit('Puzzle Menu').licenseUrl,
        'https://creativecommons.org/licenses/by/4.0/',
      );
      expect(
        credit('Correct Bell').licenseUrl,
        'https://creativecommons.org/publicdomain/zero/1.0/',
      );
      expect(
        credit('Cork').licenseUrl,
        'https://creativecommons.org/licenses/by/3.0/',
      );
      expect(
        credit('Light Machine Gun').licenseUrl,
        'https://creativecommons.org/licenses/by/4.0/',
      );
    });

    test('tells in the language of the player that the audio files were '
        'converted', () {
      for (final title in [
        'Puzzle Menu',
        'Correct Bell',
        'Cork',
        'Light Machine Gun',
      ]) {
        expect(
          credit(title).changes,
          'creditChangeConvertedToM4a',
          reason: title,
        );
      }
    });

    test('tells no changes for the unmodified font', () {
      expect(credit('Fredoka').changes, isNull);
    });
  });
}

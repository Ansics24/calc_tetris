import 'package:equablocks/l10n/game_texts.dart';

/// A third party work used in the game, with what its license requires us to
/// tell.
class Credit {
  final String title;
  final String author;
  final String license;

  /// Page with the text of the license.
  final String licenseUrl;

  /// Where the work is used in the game, in the language of the player.
  final String usage;

  /// Page the work was taken from.
  final String sourceUrl;

  /// What was changed on the original, in the language of the player, if
  /// anything.
  final String? changes;

  const Credit({
    required this.title,
    required this.author,
    required this.license,
    required this.licenseUrl,
    required this.usage,
    required this.sourceUrl,
    this.changes,
  });
}

/// All third party works of the game, described with [texts]. Keep in sync
/// with `assets/`.
List<Credit> creditsFor(GameTexts texts) => [
  Credit(
    title: 'Fredoka',
    author: 'The Fredoka Project Authors',
    license: 'SIL Open Font License 1.1',
    licenseUrl: 'https://openfontlicense.org/open-font-license-official-text/',
    usage: texts.creditUsageFont,
    sourceUrl: 'https://fonts.google.com/specimen/Fredoka',
  ),
  Credit(
    title: 'Puzzle Menu',
    author: 'caret7',
    license: 'CC BY 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/4.0/',
    usage: texts.creditUsageWelcomeMusic,
    sourceUrl: 'https://opengameart.org/content/puzzle-menu',
    changes: texts.creditChangeConvertedToM4a,
  ),
  Credit(
    title: 'Correct Bell',
    author: 'Fupi',
    license: 'CC0 1.0',
    licenseUrl: 'https://creativecommons.org/publicdomain/zero/1.0/',
    usage: texts.creditUsageSolvedSound,
    sourceUrl: 'https://opengameart.org/content/correct-bell',
    changes: texts.creditChangeConvertedToM4a,
  ),
  Credit(
    title: 'Cork',
    author: 'Blender Foundation (Yo Frankie!)',
    license: 'CC BY 3.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/3.0/',
    usage: texts.creditUsagePlacedSound,
    sourceUrl: 'https://opengameart.org/content/cork',
    changes: texts.creditChangeConvertedToM4a,
  ),
  Credit(
    title: 'Light Machine Gun',
    author: 'KuraiWolf',
    license: 'CC BY 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/4.0/',
    usage: texts.creditUsageCannonSound,
    sourceUrl: 'https://opengameart.org/content/light-machine-gun',
    changes: texts.creditChangeConvertedToM4a,
  ),
];

import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/screens/credits/credit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Full text of the font license, shipped with the font.
const String fontLicenseAsset = 'assets/fonts/OFL.txt';

/// Title of the credit whose license text is the font license.
const String _fontTitle = 'Fredoka';

/// Makes the third party works of the game show up in the license page of
/// Flutter, described with [texts]. Call once before the app starts.
void registerCreditLicenses(GameTexts texts) {
  LicenseRegistry.addLicense(() => creditLicenses(rootBundle, texts));
}

/// One license entry per credit, described with [texts]. The entry of the
/// font carries the full text of its license, read from [bundle].
Stream<LicenseEntry> creditLicenses(
  AssetBundle bundle,
  GameTexts texts,
) async* {
  for (final credit in creditsFor(texts)) {
    final fullText = credit.title == _fontTitle
        ? await bundle.loadString(fontLicenseAsset)
        : null;
    yield LicenseEntryWithLineBreaks([
      credit.title,
    ], _text(credit, texts, fullText));
  }
}

String _text(Credit credit, GameTexts texts, String? fullText) {
  final changes = credit.changes;
  final lines = [
    credit.usage,
    texts.creditAuthor(credit.author),
    texts.creditLicense(credit.license, credit.licenseUrl),
    texts.creditSource(credit.sourceUrl),
    if (changes != null) texts.creditChanges(changes),
  ];
  return [...lines, if (fullText != null) '\n$fullText'].join('\n');
}

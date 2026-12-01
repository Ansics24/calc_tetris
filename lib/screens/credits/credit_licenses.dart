import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:magic_blocks/screens/credits/credit.dart';

/// Full text of the font license, shipped with the font.
const String fontLicenseAsset = 'assets/fonts/OFL.txt';

/// Title of the credit whose license text is the font license.
const String _fontTitle = 'Fredoka';

/// Makes the third party works of the game show up in the license page of
/// Flutter. Call once before the app starts.
void registerCreditLicenses() {
  LicenseRegistry.addLicense(() => creditLicenses(rootBundle));
}

/// One license entry per credit. The entry of the font carries the full text
/// of its license, read from [bundle].
Stream<LicenseEntry> creditLicenses(AssetBundle bundle) async* {
  for (final credit in credits) {
    final fullText = credit.title == _fontTitle
        ? await bundle.loadString(fontLicenseAsset)
        : null;
    yield LicenseEntryWithLineBreaks([credit.title], _text(credit, fullText));
  }
}

String _text(Credit credit, String? fullText) {
  final lines = [
    credit.usage,
    'Urheber: ${credit.author}',
    'Lizenz: ${credit.license} (${credit.licenseUrl})',
    'Quelle: ${credit.sourceUrl}',
    if (credit.changes != null) 'Änderungen: ${credit.changes}',
  ];
  return [...lines, if (fullText != null) '\n$fullText'].join('\n');
}

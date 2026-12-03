import 'dart:io';

import 'package:test/test.dart';

/// Apple platforms only tell the app the language of the device if the app
/// lists that language in its Info.plist.
const _infoPlists = ['ios/Runner/Info.plist', 'macos/Runner/Info.plist'];

/// The languages there are ARB files for, e.g. `de` for `app_de.arb`.
Set<String> _translatedLanguages() => Directory('lib/l10n/arb')
    .listSync()
    .whereType<File>()
    .map((file) => RegExp(r'app_(\w+)\.arb$').firstMatch(file.path)?.group(1))
    .whereType<String>()
    .toSet();

/// The entries of the `CFBundleLocalizations` array of an Info.plist.
Set<String> _bundleLocalizations(String infoPlist) {
  final array = RegExp(
    r'<key>CFBundleLocalizations</key>\s*<array>(.*?)</array>',
    dotAll: true,
  ).firstMatch(infoPlist)?.group(1);
  if (array == null) return {};
  return RegExp(
    r'<string>(.*?)</string>',
  ).allMatches(array).map((match) => match.group(1)!).toSet();
}

void main() {
  for (final path in _infoPlists) {
    test('$path lists every translated language', () {
      final infoPlist = File(path).readAsStringSync();

      expect(_bundleLocalizations(infoPlist), _translatedLanguages());
    });
  }
}

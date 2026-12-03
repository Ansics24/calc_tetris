import 'dart:io';

import 'package:test/test.dart';

void main() {
  test('only lib/l10n knows the generated localizations', () {
    final offending = <String>[];
    final generatedImport = RegExp(
      r"import 'package:equablocks/l10n/generated/[^']+'",
    );
    for (final file in Directory('lib').listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      if (file.path.startsWith('lib/l10n/')) continue;
      if (generatedImport.hasMatch(file.readAsStringSync())) {
        offending.add(file.path);
      }
    }

    expect(offending, isEmpty);
  });
}

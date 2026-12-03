import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

const _arbDirectory = 'lib/l10n/arb';
const _templateLanguage = 'de';

Set<String> _messageKeys(File arb) {
  final json = jsonDecode(arb.readAsStringSync()) as Map<String, dynamic>;
  return json.keys.where((key) => !key.startsWith('@')).toSet();
}

void main() {
  final arbFiles = Directory(_arbDirectory)
      .listSync()
      .whereType<File>()
      .where((file) => file.path.endsWith('.arb'))
      .toList();
  final template = arbFiles.singleWhere(
    (file) => file.path.endsWith('_$_templateLanguage.arb'),
  );

  test('there is at least one translation besides the template', () {
    expect(arbFiles.length, greaterThan(1));
  });

  for (final arb in arbFiles.where((file) => file != template)) {
    test('${arb.uri.pathSegments.last} translates exactly the texts of the '
        'template', () {
      expect(_messageKeys(arb), _messageKeys(template));
    });
  }
}

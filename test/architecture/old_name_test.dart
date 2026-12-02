import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

/// Former name of the game, split so this file does not contain it itself.
final _oldName = RegExp(
  'ma'
  'gic',
  caseSensitive: false,
);

/// All files under version control, relative to the project root.
List<String> _trackedFiles() {
  final result = Process.runSync('git', ['ls-files', '-z', '--', '.']);
  return (result.stdout as String)
      .split('\u0000')
      .where((path) => path.isNotEmpty && File(path).existsSync())
      .toList();
}

String? _textOf(String path) {
  try {
    return utf8.decode(File(path).readAsBytesSync());
  } on FormatException {
    return null; // binary file, e.g. an image
  }
}

void main() {
  test('no file is named after the former name of the game', () {
    expect(_trackedFiles().where(_oldName.hasMatch), isEmpty);
  });

  test('no file mentions the former name of the game', () {
    final offending = [
      for (final path in _trackedFiles())
        if (_textOf(path)?.contains(_oldName) ?? false) path,
    ];

    expect(offending, isEmpty);
  });
}

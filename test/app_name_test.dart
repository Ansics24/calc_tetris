import 'dart:io';

import 'package:equablocks/screens/welcome/welcome_screen.dart';
import 'package:test/test.dart';

/// Files outside of `lib` that show the name of the game to the player, e.g.
/// below the app icon or in the title bar of a window.
const _displayNameFiles = [
  'android/app/src/main/AndroidManifest.xml',
  'ios/Runner/Info.plist',
  'macos/Runner/Info.plist',
  'web/index.html',
  'web/manifest.json',
  'linux/runner/my_application.cc',
  'windows/runner/Runner.rc',
  'windows/runner/main.cpp',
];

void main() {
  test('the game is called Equablocks', () {
    expect(WelcomeScreen.gameName, 'Equablocks');
  });

  for (final path in _displayNameFiles) {
    test('$path shows the name of the game', () {
      final content = File(path).readAsStringSync();

      expect(content, contains(WelcomeScreen.gameName));
    });
  }
}

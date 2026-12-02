import 'dart:io';

import 'package:test/test.dart';

/// Identifier of the game in the app stores and on the devices.
const _bundleId = 'de.schulte.equablocks';

/// Files that define the identifier of the game per platform.
const _bundleIdFiles = [
  'android/app/build.gradle.kts',
  'ios/Runner.xcodeproj/project.pbxproj',
  'macos/Runner/Configs/AppInfo.xcconfig',
  'macos/Runner.xcodeproj/project.pbxproj',
  'linux/CMakeLists.txt',
];

void main() {
  for (final path in _bundleIdFiles) {
    test('$path identifies the game as $_bundleId', () {
      final content = File(path).readAsStringSync();

      expect(content, contains(_bundleId));
    });
  }

  test('android publishes the game as $_bundleId', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();

    expect(gradle, contains('applicationId = "$_bundleId"'));
  });

  test('the android namespace is $_bundleId', () {
    final gradle = File('android/app/build.gradle.kts').readAsStringSync();
    final activity = File(
      'android/app/src/main/kotlin/de/schulte/equablocks/MainActivity.kt',
    );

    expect(gradle, contains('namespace = "$_bundleId"'));
    expect(activity.readAsStringSync(), startsWith('package $_bundleId\n'));
  });

  test('the linux application id is $_bundleId', () {
    final cmake = File('linux/CMakeLists.txt').readAsStringSync();

    expect(cmake, contains('set(APPLICATION_ID "$_bundleId")'));
  });
}

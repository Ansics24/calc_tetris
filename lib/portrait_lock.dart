import 'package:flutter/services.dart';

/// Lets the device show the game in the upright portrait orientation only.
Future<void> lockToPortrait() =>
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

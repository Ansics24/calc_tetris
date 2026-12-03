import 'package:equablocks/streak/daily_streak_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('requires 2 minutes of play per day by default', () {
    expect(dailyStreakMinimumPlayTime, const Duration(minutes: 2));
  });
}

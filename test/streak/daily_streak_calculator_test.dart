import 'package:equablocks/persistence/model/play_day.dart';
import 'package:equablocks/streak/daily_streak_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

const _minimum = Duration(minutes: 2);
final _today = DateTime(2026, 12, 3, 18, 30);

PlayDay _day(int daysAgo, {Duration playTime = _minimum}) => PlayDay(
  day: DateTime(_today.year, _today.month, _today.day - daysAgo),
  playTime: playTime,
);

int _streak(List<PlayDay> days) => currentStreak(
  days: days,
  today: _today,
  minimumPlayTime: _minimum,
);

void main() {
  test('is 0 without any played day', () {
    expect(_streak([]), 0);
  });

  test('counts today when the minimum was reached', () {
    expect(_streak([_day(0)]), 1);
  });

  test('counts consecutive days up to today', () {
    expect(_streak([_day(0), _day(1), _day(2)]), 3);
  });

  test('does not depend on the order of the days', () {
    expect(_streak([_day(2), _day(0), _day(1)]), 3);
  });

  test('keeps the streak of yesterday while today is not played yet', () {
    expect(_streak([_day(1), _day(2)]), 2);
  });

  test('is broken when neither today nor yesterday was played', () {
    expect(_streak([_day(2), _day(3)]), 0);
  });

  test('stops at a gap', () {
    expect(_streak([_day(0), _day(1), _day(3), _day(4)]), 2);
  });

  test('does not count a day below the minimum', () {
    final short = _day(1, playTime: _minimum - const Duration(seconds: 1));

    expect(_streak([_day(0), short, _day(2)]), 1);
  });

  test('counts a day with more than the minimum', () {
    expect(_streak([_day(0, playTime: const Duration(hours: 1))]), 1);
  });

  test('ignores the time of day of today', () {
    final lateToday = DateTime(2026, 12, 3, 23, 59);

    final streak = currentStreak(
      days: [_day(0)],
      today: lateToday,
      minimumPlayTime: _minimum,
    );

    expect(streak, 1);
  });

  test('counts across the end of a month and a year', () {
    final newYear = DateTime(2027, 1, 1, 9);
    final days = [
      PlayDay(day: DateTime(2027, 1, 1), playTime: _minimum),
      PlayDay(day: DateTime(2026, 12, 31), playTime: _minimum),
      PlayDay(day: DateTime(2026, 12, 30), playTime: _minimum),
    ];

    expect(
      currentStreak(days: days, today: newYear, minimumPlayTime: _minimum),
      3,
    );
  });

  test('ignores days in the future', () {
    expect(_streak([_day(-1), _day(-2)]), 0);
  });
}

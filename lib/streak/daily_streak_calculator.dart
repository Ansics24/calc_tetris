import 'package:equablocks/persistence/model/play_day.dart';

/// The number of consecutive days up to [today] on which at least
/// [minimumPlayTime] was played.
///
/// A streak that reaches up to yesterday still counts, as the player may
/// still play today. Days in the future are ignored.
int currentStreak({
  required List<PlayDay> days,
  required DateTime today,
  required Duration minimumPlayTime,
}) {
  final reached = {
    for (final day in days)
      if (day.playTime >= minimumPlayTime) _dateOnly(day.day),
  };
  var cursor = _dateOnly(today);
  if (!reached.contains(cursor)) {
    cursor = _previousDay(cursor);
  }
  var streak = 0;
  while (reached.contains(cursor)) {
    streak++;
    cursor = _previousDay(cursor);
  }
  return streak;
}

DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

DateTime _previousDay(DateTime date) =>
    DateTime(date.year, date.month, date.day - 1);

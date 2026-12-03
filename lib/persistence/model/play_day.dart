/// How long a game mode was played on one calendar day.
class PlayDay {
  /// The day without a time of day.
  final DateTime day;

  final Duration playTime;

  const PlayDay({required this.day, required this.playTime});
}

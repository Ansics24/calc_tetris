import 'dart:developer' as dev;

/// Collects the time a game is played and hands it over in portions, so little
/// is lost if the app is killed.
class PlayTimeTracker {
  final Duration flushInterval;
  final Future<void> Function(Duration playTime) onFlush;

  /// While paused, no time is collected.
  bool paused = false;

  int _collectedMicroseconds = 0;

  PlayTimeTracker({required this.flushInterval, required this.onFlush});

  /// Collects [dt] seconds and flushes once the interval is reached.
  void update(double dt) {
    if (paused) return;
    _collectedMicroseconds += (dt * Duration.microsecondsPerSecond).round();
    if (_collectedMicroseconds >= flushInterval.inMicroseconds) {
      flush();
    }
  }

  /// Hands over the collected time. A failing [onFlush] must not disturb the
  /// game.
  Future<void> flush() async {
    if (_collectedMicroseconds <= 0) return;
    final playTime = Duration(microseconds: _collectedMicroseconds);
    _collectedMicroseconds = 0;
    try {
      await onFlush(playTime);
    } catch (error) {
      dev.log('Could not save the play time: $error');
    }
  }
}

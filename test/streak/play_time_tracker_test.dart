import 'package:equablocks/streak/play_time_tracker.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late List<Duration> flushed;
  late PlayTimeTracker tracker;

  setUp(() {
    flushed = [];
    tracker = PlayTimeTracker(
      flushInterval: const Duration(seconds: 10),
      onFlush: (playTime) async => flushed.add(playTime),
    );
  });

  test('flushes nothing as long as the interval is not reached', () {
    tracker.update(9.5);

    expect(flushed, isEmpty);
  });

  test('flushes the collected time when the interval is reached', () {
    tracker.update(6);
    tracker.update(4);

    expect(flushed, [const Duration(seconds: 10)]);
  });

  test('starts collecting again after a flush', () {
    tracker.update(10);
    tracker.update(10.5);

    expect(flushed, [
      const Duration(seconds: 10),
      const Duration(milliseconds: 10500),
    ]);
  });

  test('flush hands over the rest at once', () {
    tracker.update(3);

    tracker.flush();

    expect(flushed, [const Duration(seconds: 3)]);
  });

  test('flush without collected time does nothing', () {
    tracker.flush();
    tracker.update(2);
    tracker.flush();
    tracker.flush();

    expect(flushed, [const Duration(seconds: 2)]);
  });

  test('collects nothing while paused', () {
    tracker.paused = true;
    tracker.update(30);
    tracker.paused = false;
    tracker.update(1);
    tracker.flush();

    expect(flushed, [const Duration(seconds: 1)]);
  });

  test('is not disturbed by a failing flush', () {
    final failing = PlayTimeTracker(
      flushInterval: const Duration(seconds: 1),
      onFlush: (_) => Future.error(StateError('database is broken')),
    );

    expect(() => failing.update(2), returnsNormally);
  });
}

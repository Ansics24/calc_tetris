import 'package:equablocks/l10n/resolve_game_texts.dart';
import 'package:equablocks/screens/tutorial/tutorial_script.dart';
import 'package:equablocks/screens/tutorial/tutorial_step.dart';
import 'package:equablocks/streak/daily_streak_config.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

String _lastMessage(Locale locale) {
  final steps = tutorialScript(resolveGameTexts([locale]));
  return (steps.last as MessageStep).text;
}

void main() {
  final minutes = dailyStreakMinimumPlayTime.inMinutes.toString();

  test('the last step still leads back to the start', () {
    final steps = tutorialScript(resolveGameTexts([const Locale('de')]));

    expect((steps.last as MessageStep).buttonLabel, isNotNull);
  });

  test('the last german message explains the daily streak', () {
    final text = _lastMessage(const Locale('de'));

    expect(text, contains('Tage in Folge'));
    expect(text, contains('$minutes Minuten'));
  });

  test('the last english message explains the daily streak', () {
    final text = _lastMessage(const Locale('en'));

    expect(text, contains('days in a row'));
    expect(text, contains('$minutes minutes'));
  });
}

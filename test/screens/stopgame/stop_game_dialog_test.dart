import 'package:equablocks/l10n/has_game_texts.dart';
import 'package:equablocks/screens/stopgame/stop_game_dialog.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/pump_with_texts.dart';

StopGameDialog _dialog({
  void Function()? onConfirm,
  void Function()? onCancel,
}) => StopGameDialog(
  size: Vector2(400, 800),
  onConfirm: onConfirm ?? () {},
  onCancel: onCancel ?? () {},
);

/// The dialog takes its texts from the tree, so it builds its parts only
/// once it is mounted.
Future<StopGameDialog> _pumpDialog(
  WidgetTester tester, {
  void Function()? onConfirm,
  void Function()? onCancel,
}) => pumpWithTexts(
  tester,
  _dialog(onConfirm: onConfirm, onCancel: onCancel),
);

void main() {
  testWidgets('asks in the language of the player whether the game should '
      'really end', (tester) async {
    final dialog = await _pumpDialog(tester);

    expect(dialog, isA<HasGameTexts>());
    expect(dialog.messageText.text, 'stopGameQuestion');
  });

  testWidgets('offers yes and no in the language of the player', (
    tester,
  ) async {
    final dialog = await _pumpDialog(tester);

    expect(dialog.yesButton.label, 'yes');
    expect(dialog.noButton.label, 'no');
  });

  testWidgets('places the buttons side by side below the message', (
    tester,
  ) async {
    final dialog = await _pumpDialog(tester);

    expect(dialog.yesButton.y, dialog.noButton.y);
    expect(dialog.yesButton.x, lessThan(dialog.noButton.x));
    expect(dialog.yesButton.y, greaterThan(dialog.messageText.y));
  });

  testWidgets('keeps the buttons inside the dialog size', (tester) async {
    final dialog = await _pumpDialog(tester);

    for (final button in [dialog.yesButton, dialog.noButton]) {
      expect(button.x, greaterThanOrEqualTo(0));
      expect(button.y, greaterThanOrEqualTo(0));
      expect(button.x + button.width, lessThanOrEqualTo(400));
      expect(button.y + button.height, lessThanOrEqualTo(800));
    }
  });

  testWidgets('confirms when yes is pressed', (tester) async {
    var confirmed = 0;
    var cancelled = 0;
    final dialog = await _pumpDialog(
      tester,
      onConfirm: () => confirmed++,
      onCancel: () => cancelled++,
    );

    dialog.yesButton.press();

    expect(confirmed, 1);
    expect(cancelled, 0);
  });

  testWidgets('cancels when no is pressed', (tester) async {
    var confirmed = 0;
    var cancelled = 0;
    final dialog = await _pumpDialog(
      tester,
      onConfirm: () => confirmed++,
      onCancel: () => cancelled++,
    );

    dialog.noButton.press();

    expect(cancelled, 1);
    expect(confirmed, 0);
  });

  test('covers the whole game and is drawn above it', () {
    final dialog = _dialog();

    expect(dialog.size, Vector2(400, 800));
    expect(dialog.priority, greaterThanOrEqualTo(1000));
  });

  test('swallows taps and drags so the game below stays untouched', () {
    final dialog = _dialog();

    expect(dialog, isA<TapCallbacks>());
    expect(dialog, isA<DragCallbacks>());
  });
}

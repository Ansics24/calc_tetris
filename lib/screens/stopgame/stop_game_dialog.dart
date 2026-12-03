import 'dart:async';

import 'package:equablocks/l10n/has_game_texts.dart';
import 'package:equablocks/screens/stopgame/dialog_button.dart';
import 'package:equablocks/theme/light_theme.dart';
import 'package:equablocks/theme/text_theme.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/painting.dart';

/// Modal question whether the running game should really be ended. Covers the
/// whole game and swallows taps and drags so nothing below is touched.
class StopGameDialog extends PositionComponent
    with TapCallbacks, DragCallbacks, HasGameTexts {
  static const double _panelHeight = 160;
  static const double _buttonGap = 20;

  final void Function() onConfirm;
  final void Function() onCancel;

  StopGameDialog({
    required Vector2 size,
    required this.onConfirm,
    required this.onCancel,
  }) : super(size: size, priority: 1000);

  late final TextComponent messageText;
  late final DialogButton yesButton;
  late final DialogButton noButton;

  /// Builds the parts here, as the texts are only known once the dialog is
  /// part of the component tree.
  @override
  FutureOr<void> onLoad() async {
    final buttonSize = Vector2(100, 44);
    final centerX = size.x / 2;
    final centerY = size.y / 2;
    messageText = TextComponent(
      text: texts.stopGameQuestion,
      anchor: Anchor.center,
      position: Vector2(centerX, centerY - 30),
      textRenderer: TextPaint(
        style: textTheme.titleLarge!.copyWith(color: colorScheme.onSurface),
      ),
    );
    final buttonY = centerY + 5;
    yesButton = DialogButton(
      label: texts.yes,
      onPressed: onConfirm,
      size: buttonSize,
      position: Vector2(centerX - _buttonGap / 2 - buttonSize.x, buttonY),
    );
    noButton = DialogButton(
      label: texts.no,
      onPressed: onCancel,
      size: buttonSize,
      position: Vector2(centerX + _buttonGap / 2, buttonY),
    );
    await addAll([messageText, yesButton, noButton]);
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.x, size.y),
      Paint()..color = colorScheme.scrim.withAlpha(0x99),
    );
    final panel = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.x / 2, size.y / 2),
        width: size.x * 0.8,
        height: _panelHeight,
      ),
      const Radius.circular(24),
    );
    canvas.drawRRect(panel, Paint()..color = colorScheme.surfaceContainerHigh);
    canvas.drawRRect(
      panel,
      Paint()
        ..color = colorScheme.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }
}

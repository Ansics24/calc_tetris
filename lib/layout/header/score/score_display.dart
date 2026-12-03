import 'package:equablocks/l10n/has_game_texts.dart';
import 'package:equablocks/layout/header/score/count_up_animation.dart';
import 'package:equablocks/layout/header/score/score_display_style.dart';
import 'package:equablocks/theme/light_theme.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Shows a score and counts smoothly up whenever [score] is raised.
class ScoreDisplay extends PositionComponent with HasGameTexts {
  final ScoreDisplayStyle style;
  final CountUpAnimation _animation;
  late final BoxPainter _decorationPainter = style.decoration.createBoxPainter(
    () {},
  );
  late final TextPaint _textPaint = TextPaint(style: style.textStyle);
  late final TextPaint _labelPaint = TextPaint(style: style.labelStyle);

  /// Shown above the score, in the language of the player.
  late final String label;

  ScoreDisplay({
    super.size,
    super.position,
    super.anchor,
    ScoreDisplayStyle? style,
    double countUpDuration = 1.2,
  }) : style = style ?? ScoreDisplayStyle.fromColorScheme(colorScheme),
       _animation = CountUpAnimation(duration: countUpDuration);

  int get displayedScore => _animation.value;

  /// True while the shown score is still on its way to the latest [score].
  bool get isCountingUp => _animation.isAnimating;

  set score(int value) => _animation.animateTo(value);

  @override
  void onLoad() {
    label = texts.scoreLabel;
  }

  @override
  void update(double dt) {
    super.update(dt);
    _animation.update(dt);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    _decorationPainter.paint(
      canvas,
      Offset.zero,
      ImageConfiguration(size: Size(size.x, size.y)),
    );
    _textPaint.render(
      canvas,
      displayedScore.toString(),
      Vector2(size.x / 2, size.y * 0.62),
      anchor: Anchor.center,
    );
    _labelPaint.render(
      canvas,
      label,
      Vector2(size.x / 2, size.y * 0.2),
      anchor: Anchor.center,
    );
  }
}

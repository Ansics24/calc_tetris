import 'package:equablocks/l10n/has_game_texts.dart';
import 'package:equablocks/screens/gameover/game_over_hint.dart';
import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/pump_with_texts.dart';

void main() {
  testWidgets('tells the player in their language that the game is over', (
    tester,
  ) async {
    final hint = await pumpWithTexts(
      tester,
      GameOverHint(size: Vector2(300, 600)),
    );

    expect(hint, isA<HasGameTexts>());
    expect(hint.message, 'gameOver');
  });

  test('takes the size it is given', () {
    final hint = GameOverHint(size: Vector2(300, 600));

    expect(hint.size, Vector2(300, 600));
  });
}

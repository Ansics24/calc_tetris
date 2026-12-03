import 'package:equablocks/equablocks_game.dart';
import 'package:equablocks/l10n/game_texts_scope.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_game_texts.dart';

void main() {
  test('offers its texts to all of its components', () {
    final texts = FakeGameTexts();

    final game = EquablocksGame(texts: texts);

    expect(game, isA<GameTextsScope>());
    expect(game.texts, same(texts));
  });

  testWidgets('uses the language of the device when no texts are given', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    expect(EquablocksGame().texts.gameOver, 'Game over!');
  });
}

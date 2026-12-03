import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/game_texts_scope.dart';
import 'package:flame/game.dart';

import 'fake_game_texts.dart';

/// A plain game that offers texts like the real game does, for tests that
/// host whole screens. Uses [FakeGameTexts] unless [texts] are given.
class TextsGame extends FlameGame implements GameTextsScope {
  @override
  final GameTexts texts;

  TextsGame({GameTexts? texts}) : texts = texts ?? FakeGameTexts();
}

import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/game_texts_provider.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_game_texts.dart';

/// Mounts [component] in a running game below a [GameTextsProvider], so it
/// can use its texts. Uses [FakeGameTexts] unless [texts] are given.
Future<T> pumpWithTexts<T extends Component>(
  WidgetTester tester,
  T component, {
  GameTexts? texts,
}) async {
  final game = FlameGame();
  await tester.pumpWidget(GameWidget(game: game));
  await tester.pump();
  game.add(GameTextsProvider(texts ?? FakeGameTexts())..add(component));
  await tester.pump();
  return component;
}

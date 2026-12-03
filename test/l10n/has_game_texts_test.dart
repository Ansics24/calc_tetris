import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/game_texts_provider.dart';
import 'package:equablocks/l10n/game_texts_scope.dart';
import 'package:equablocks/l10n/has_game_texts.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_game_texts.dart';

class _TextUser extends Component with HasGameTexts {}

class _ScopedGame extends FlameGame implements GameTextsScope {
  @override
  final GameTexts texts;

  _ScopedGame(this.texts);
}

Future<FlameGame> _pumpGame(WidgetTester tester, [FlameGame? game]) async {
  final pumped = game ?? FlameGame();
  await tester.pumpWidget(GameWidget(game: pumped));
  await tester.pump();
  return pumped;
}

void main() {
  testWidgets('finds the texts of the provider above it', (tester) async {
    final game = await _pumpGame(tester);
    final texts = FakeGameTexts();
    final user = _TextUser();
    game.add(GameTextsProvider(texts)..add(Component()..add(user)));
    await tester.pump();

    expect(user.texts, same(texts));
  });

  testWidgets('uses the nearest provider when providers are nested', (
    tester,
  ) async {
    final game = await _pumpGame(tester);
    final outer = FakeGameTexts();
    final inner = FakeGameTexts();
    final user = _TextUser();
    game.add(
      GameTextsProvider(outer)..add(GameTextsProvider(inner)..add(user)),
    );
    await tester.pump();

    expect(user.texts, same(inner));
  });

  testWidgets('finds the texts of a game that is a texts scope', (
    tester,
  ) async {
    final texts = FakeGameTexts();
    final game = await _pumpGame(tester, _ScopedGame(texts));
    final user = _TextUser();
    game.add(user);
    await tester.pump();

    expect(user.texts, same(texts));
  });

  testWidgets('explains the problem when no texts are provided above it', (
    tester,
  ) async {
    final game = await _pumpGame(tester);
    final user = _TextUser();
    game.add(user);
    await tester.pump();

    expect(
      () => user.texts,
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'message',
          contains('GameTextsScope'),
        ),
      ),
    );
  });

  test('explains the problem when used before it is added to a tree', () {
    expect(() => _TextUser().texts, throwsStateError);
  });
}

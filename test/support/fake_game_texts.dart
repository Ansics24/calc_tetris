import 'package:equablocks/l10n/game_texts.dart';

/// Answers every text with the name of the asked member, e.g. `gameOver`.
/// Lets tests check which text is shown without depending on a language and
/// without changes whenever [GameTexts] grows.
class FakeGameTexts implements GameTexts {
  static final _symbolName = RegExp(r'Symbol\("(.*)"\)');

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final name = _symbolName
        .firstMatch(invocation.memberName.toString())!
        .group(1)!;
    if (invocation.positionalArguments.isEmpty) return name;
    return '$name(${invocation.positionalArguments.join(', ')})';
  }
}

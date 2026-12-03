import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/game_texts_scope.dart';
import 'package:flame/components.dart';

/// Gives a component access to the [GameTexts] of the nearest
/// [GameTextsScope] above it.
///
/// Only usable once the component is part of a tree, e.g. in `onLoad` or
/// `onMount`, not in its constructor.
mixin HasGameTexts on Component {
  GameTexts? _texts;

  GameTexts get texts => _texts ??= _findTexts();

  GameTexts _findTexts() {
    final scope = ancestors().whereType<GameTextsScope>().firstOrNull;
    if (scope == null) {
      throw StateError(
        '$runtimeType needs a GameTextsScope (e.g. a GameTextsProvider) '
        'above it in the component tree. Use texts only after the component '
        'was added, e.g. in onLoad.',
      );
    }
    return scope.texts;
  }
}

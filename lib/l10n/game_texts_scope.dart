import 'package:equablocks/l10n/game_texts.dart';

/// Something in the component tree that offers [GameTexts] to all components
/// below it, e.g. the game or a [GameTextsProvider].
abstract interface class GameTextsScope {
  GameTexts get texts;
}

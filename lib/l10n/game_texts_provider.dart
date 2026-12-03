import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/game_texts_scope.dart';
import 'package:flame/components.dart';

/// Offers [texts] to all components below it. A provider deeper in the tree
/// overrides the texts of the ones above.
class GameTextsProvider extends Component implements GameTextsScope {
  @override
  final GameTexts texts;

  GameTextsProvider(this.texts);
}

import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/screens/tutorial/tutorial_step.dart';
import 'package:equablocks/streak/daily_streak_config.dart';
import 'package:equablocks/util/int_vector_2.dart';

/// The size of the grid all tutorial boards use.
final IntVector2 tutorialGridSize = IntVector2.square(11);

/// The steps of the tutorial in the order the player goes through them, with
/// the given [texts].
///
/// Explains: 1. moving the block, 2. rotating it, 3. horizontal equations,
/// 4. vertical equations, 5. that more numbers and multi digit numbers earn
/// more points, 6. the cannon power-up.
///
/// Blocks enter the grid at its upper border, and a block is moved down
/// first and sideways afterwards, so it never has to cross the prepared
/// blocks.
List<TutorialStep> tutorialScript(GameTexts texts) => [
  MessageStep(
    texts.tutorialWelcome,
  ),
  PlayStep(
    hint: texts.tutorialMoveHint,
    gridRows: _grid({9: '..2+3'}),
    blockRows: ['=5'],
    spawnPosition: IntVector2(7, 0),
    solutionPosition: IntVector2(5, 9),
    solutionRotations: 0,
  ),
  MessageStep(
    texts.tutorialRotate,
  ),
  PlayStep(
    hint: texts.tutorialRotateHint,
    gridRows: _grid({9: '..4+4'}),
    blockRows: ['8', '='],
    spawnPosition: IntVector2(8, 0),
    solutionPosition: IntVector2(5, 9),
    solutionRotations: 1,
  ),
  MessageStep(
    texts.tutorialHorizontal,
  ),
  MessageStep(
    texts.tutorialVertical,
  ),
  PlayStep(
    hint: texts.tutorialVerticalHint,
    gridRows: _grid({6: '.....6', 7: '.....-', 8: '.....2'}),
    blockRows: ['=', '4'],
    spawnPosition: IntVector2(8, 0),
    solutionPosition: IntVector2(5, 9),
    solutionRotations: 0,
  ),
  MessageStep(
    texts.tutorialPoints,
  ),
  PlayStep(
    hint: texts.tutorialPointsHint,
    gridRows: _grid({9: '.1+2+3'}),
    blockRows: ['=6'],
    spawnPosition: IntVector2(7, 0),
    solutionPosition: IntVector2(6, 9),
    solutionRotations: 0,
  ),
  MessageStep(
    texts.tutorialMultiDigit,
  ),
  PlayStep(
    hint: texts.tutorialMultiDigitHint,
    gridRows: _grid({9: '.12+3'}),
    blockRows: ['=15'],
    spawnPosition: IntVector2(7, 0),
    solutionPosition: IntVector2(5, 9),
    solutionRotations: 0,
    findsCannon: true,
  ),
  MessageStep(
    texts.tutorialCannonFound,
  ),
  MessageStep(
    texts.tutorialCannonExplained,
  ),
  CannonStep(
    hint: texts.tutorialCannonHint,
    activeHint: texts.tutorialCannonActiveHint,
    gridRows: _grid({10: '...7+9'}),
    blockRows: ['=5'],
    spawnPosition: IntVector2(7, 0),
    targets: [IntVector2(3, 10), IntVector2(4, 10), IntVector2(5, 10)],
  ),
  MessageStep(
    texts.tutorialCannonDone,
  ),
  MessageStep(
    texts.tutorialFinished(dailyStreakMinimumPlayTime.inMinutes),
    buttonLabel: texts.tutorialBackToStart,
  ),
];

/// The rows of a grid that is empty except for the given [rows]. A text of a
/// row starts at the left border of the grid; `.` marks an empty cell.
List<String> _grid(Map<int, String> rows) {
  final width = tutorialGridSize.x;
  final height = tutorialGridSize.y;
  return List.generate(
    height,
    (y) => (rows[y] ?? '').padRight(width, '.'),
  );
}

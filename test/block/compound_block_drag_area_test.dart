import 'package:equablocks/block/behaviour/snap_to_grid_when_dragging_behaviour.dart';
import 'package:equablocks/block/compound_block_component.dart';
import 'package:equablocks/block/math/math_single_block_component_factory.dart';
import 'package:equablocks/block/math/model/math_number_block.dart';
import 'package:equablocks/block/math/seed/compoundblock_model_generator.dart';
import 'package:equablocks/block/math/seed/next_block_planner.dart';
import 'package:equablocks/block/math/seed/spawn_position_chooser.dart';
import 'package:equablocks/block/math/valid_equation_solution_strategy.dart';
import 'package:equablocks/block/model/single_block.dart';
import 'package:equablocks/grid/endless_game_grid_controller.dart';
import 'package:equablocks/grid/grid.dart';
import 'package:equablocks/util/int_vector_2.dart';
import 'package:flame/game.dart';
import 'package:flutter_test/flutter_test.dart';

/// Always a block of two cells below each other, like in the tutorial:
/// one cell wide and two cells high (`model[x][y]`).
class _TwoCellsBelowEachOtherGenerator
    implements CompoundblockModelGenerator {
  @override
  List<List<SingleBlock>> generate() => [
    [MathNumberBlock(number: 8), MathNumberBlock(number: 1)],
  ];
}

class _CenterChooser implements SpawnPositionChooser {
  @override
  IntVector2 choose(List<IntVector2> candidates) => IntVector2(4, 3);
}

/// Shows a grid with a first block of two cells below each other, arrived.
Future<Grid> _pumpGridWithTallBlock(WidgetTester tester) async {
  final game = FlameGame();
  final grid = Grid(
    blockCount: IntVector2.square(11),
    singleBlockComponentFactory: newComponentFromBlockModel,
    controllerFactory: (gridModel, grid) => EndlessGameGridController(
      gridModel: gridModel,
      grid: grid,
      solutionStrategy: ValidEquationSolutionStrategy(),
      nextBlockPlanner: NextBlockPlanner(
        generator: _TwoCellsBelowEachOtherGenerator(),
      ),
      singleBlockComponentFactory: newComponentFromBlockModel,
      spawnPositionChooser: _CenterChooser(),
      powerUpFindChances: const {},
    ),
    size: Vector2(440, 440),
  );
  await tester.pumpWidget(GameWidget(game: game));
  await tester.pump();
  game.add(grid);
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  return grid;
}

CompoundBlockComponent _currentBlock(Grid grid) =>
    grid.endlessController.currentBlock!;

SnapToGridWhenDraggingBehaviour _dragArea(CompoundBlockComponent block) =>
    block.children.whereType<SnapToGridWhenDraggingBehaviour>().single;

extension on Grid {
  EndlessGameGridController get endlessController =>
      controller as EndlessGameGridController;
}

void main() {
  testWidgets('the drag area covers the cells of the block', (tester) async {
    final grid = await _pumpGridWithTallBlock(tester);
    final cell = grid.cellSize;
    final dragArea = _dragArea(_currentBlock(grid));

    expect(dragArea.containsLocalPoint(Vector2(cell * 0.5, cell * 0.5)), true);
    expect(dragArea.containsLocalPoint(Vector2(cell * 0.5, cell * 1.5)), true);
  });

  testWidgets('the drag area covers the cells of the block once rotated', (
    tester,
  ) async {
    final grid = await _pumpGridWithTallBlock(tester);
    final cell = grid.cellSize;
    final block = _currentBlock(grid);

    block.rotate();
    await tester.pump(const Duration(milliseconds: 200));

    // The block is two cells wide and one cell high now.
    final dragArea = _dragArea(block);
    expect(dragArea.containsLocalPoint(Vector2(cell * 0.5, cell * 0.5)), true);
    expect(dragArea.containsLocalPoint(Vector2(cell * 1.5, cell * 0.5)), true);
  });

  testWidgets('the drag area leaves the old cells once rotated', (
    tester,
  ) async {
    final grid = await _pumpGridWithTallBlock(tester);
    final cell = grid.cellSize;
    final block = _currentBlock(grid);

    block.rotate();
    await tester.pump(const Duration(milliseconds: 200));

    final dragArea = _dragArea(block);
    expect(dragArea.containsLocalPoint(Vector2(cell * 0.5, cell * 1.5)), false);
  });
}

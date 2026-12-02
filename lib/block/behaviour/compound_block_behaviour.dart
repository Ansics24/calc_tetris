import 'package:equablocks/block/compound_block_component.dart';
import 'package:equablocks/grid/grid.dart';
import 'package:equablocks/grid/grid_controller.dart';
import 'package:flame/components.dart';

abstract class CompoundBlockBehaviour extends PositionComponent {
  late double cellSize;
  late GridController gridController;
  late CompoundBlockComponent owner;

  @override
  void onMount() {
    final grid = findParent<Grid>();
    cellSize = grid!.cellSize;
    owner = findParent<CompoundBlockComponent>()!;
    gridController = grid.controller;
    size = owner.size;
  }
}

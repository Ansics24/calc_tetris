import 'package:equablocks/block/solution_strategy_singlerun_result.dart';
import 'package:equablocks/grid/model/grid_model.dart';
import 'package:equablocks/util/int_vector_2.dart';

abstract interface class SolutionStrategy {
  SolutionStrategySinglerunResult execute(
    GridModel gridModel, {
    required List<IntVector2> triggeringPositions,
  });
}

import 'package:equablocks/block/block_component.dart';
import 'package:equablocks/util/int_vector_2.dart';

abstract interface class PositionInGridAware {
  IntVector2? positionInGrid(BlockComponent component);
}

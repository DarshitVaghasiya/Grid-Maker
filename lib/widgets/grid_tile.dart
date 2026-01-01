import 'package:flutter/material.dart';
import 'package:grid_maker/Models/grid_type.dart';
import 'regular_grid_painter.dart';
import 'shape_grid_painter.dart';

class GridTileWidget extends StatelessWidget {
  final GridItem item;
  final bool selected;

  const GridTileWidget({super.key, required this.item, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Center(child: _buildPreview());
  }

  Widget _buildPreview() {
    /// 🟦 SHAPE GRID
    if (item.kind == GridKind.shape && item.shape != null) {
      return FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: 150,
          height: 150,
          child: CustomPaint(
            painter: ShapeGridPainter(
              item.shape!,
              color: Colors.blue,
              strokeWidth: selected ? 8 : 6,
            ),
          ),
        ),
      );
    }

    /// 🔲 REGULAR GRID
    if (item.kind == GridKind.regular &&
        item.rows != null &&
        item.columns != null) {
      return FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: 70,
          height: 70,
          child: CustomPaint(
            painter: RegularGridPainter(
              item.rows!,
              item.columns!,
              Colors.blue,
              selected ? 5 : 3,
            ),
          ),
        ),
      );
    }

    /// ❌ FALLBACK (should never happen)
    return const Icon(Icons.error, color: Colors.red);
  }
}

import 'package:flutter/material.dart';
import 'package:grid_maker/Data/grid_data.dart';
import 'package:grid_maker/Models/grid_type.dart';
import 'package:grid_maker/widgets/regular_grid_painter.dart';
import 'package:grid_maker/widgets/shape_grid_painter.dart';

class EditorGridPanel extends StatelessWidget {
  final GridItem selectedGrid;
  final ValueChanged<GridItem> onGridSelected;

  const EditorGridPanel({
    super.key,
    required this.selectedGrid,
    required this.onGridSelected,
  });

  int gridCapacity(GridItem item) {
    if (item.kind == GridKind.regular) {
      return item.rows! * item.columns!;
    } else {
      return 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final allGrids = gridPages.expand((e) => e).toList();

    // 🔥 FILTER BASED ON SELECTED GRID TYPE
    final grids = allGrids.where((item) {
      return gridCapacity(item) == gridCapacity(selectedGrid);
    }).toList();

    return _panelWrapper(
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: grids.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, index) {
          final item = grids[index];

          final selected =
              item.kind == selectedGrid.kind &&
              item.rows == selectedGrid.rows &&
              item.columns == selectedGrid.columns &&
              item.shape == selectedGrid.shape;

          return GestureDetector(
            onTap: () => onGridSelected(item),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 70,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(),
              child: CustomPaint(
                painter: item.kind == GridKind.regular
                    ? RegularGridPainter(
                        item.rows!,
                        item.columns!,
                        Colors.blue,
                        selected ? 3.5 : 2,
                      )
                    : ShapeGridPainter(
                        item.shape!,
                        color: Colors.blue,
                        strokeWidth: selected ? 3.5 : 2,
                        padding: 6, // 🔥 SMALL → shape looks BIG
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _panelWrapper({required Widget child}) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, -6),
            color: Colors.black.withOpacity(0.12),
          ),
        ],
      ),
      child: child,
    );
  }
}

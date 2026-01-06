import 'package:flutter/material.dart';
import 'package:grid_maker/Data/grid_data.dart';
import 'package:grid_maker/Models/grid_type.dart';
import 'package:grid_maker/widgets/grid_tile.dart';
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

  int gridCapacity(GridItem item) => item.slots;

  @override
  Widget build(BuildContext context) {
    final allGrids = gridPages.expand((e) => e).toList();

    final grids = allGrids.where((item) {
      return item.slots == selectedGrid.slots;
    }).toList();

    return _panelWrapper(
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: grids.length,
        separatorBuilder: (_, __) => const SizedBox(width: 20),
        itemBuilder: (_, index) {
          final item = grids[index];

          final selected =
              item.kind == selectedGrid.kind &&
              item.slots == selectedGrid.slots &&
              item.shape == selectedGrid.shape &&
              item.layout?.id == selectedGrid.layout?.id;

          return GestureDetector(
            onTap: () => onGridSelected(item),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 70,
              height: 70,
              child: CustomPaint(
                painter: item.kind == GridKind.regular
                    ? RegularGridPainter(
                        rows: item.layout == null ? item.rows : null,
                        columns: item.layout == null ? item.columns : null,
                        rects: item.layout?.rects,
                        color: Colors.blue,
                        strokeWidth: selected ? 5 : 3,
                      )
                    : ShapePreviewPainter(
                        rows: item.rows!,
                        columns: item.columns!,
                        shape: item.shape!,
                        color: Colors.blue,
                        strokeWidth: selected ? 3.5 : 2,
                        padding: 4,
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
      padding: const EdgeInsets.only(top: 12, bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
        boxShadow: [
          BoxShadow(
            blurRadius: 18,
            offset: const Offset(0, -6),
            color: Colors.black.withOpacity(0.1),
          ),
        ],
      ),
      child: child,
    );
  }
}

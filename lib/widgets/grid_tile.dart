import 'package:flutter/material.dart';
import 'package:grid_maker/Models/grid_type.dart';
import 'package:grid_maker/widgets/shape_image_clipper.dart';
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
            painter: ShapePreviewPainter(
              rows: item.rows!,
              columns: item.columns!,
              shape: item.shape!,
              color: Colors.blue,
              strokeWidth: selected ? 9 : 6,
            ),
          ),
        ),
      );
    }

    /// 🔲 REGULAR GRID
    if (item.kind == GridKind.regular) {
      return FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: 70,
          height: 70,
          child: CustomPaint(
            painter: RegularGridPainter(
              rows: item.layout == null ? item.rows : null,
              columns: item.layout == null ? item.columns : null,
              rects: item.layout?.rects,
              color: Colors.blue,
              strokeWidth: selected ? 5 : 3,
            ),
          ),
        ),
      );
    }

    /// ❌ FALLBACK (should never happen)
    return const Icon(Icons.error, color: Colors.red);
  }
}

class ShapePreviewPainter extends CustomPainter {
  final int rows;
  final int columns;
  final String shape;
  final Color color;
  final double strokeWidth;
  final double padding;

  ShapePreviewPainter({
    required this.rows,
    required this.columns,
    required this.shape,
    required this.color,
    required this.strokeWidth,
    this.padding = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = color
      ..strokeCap = StrokeCap.square;

    // 🔥 Outer border slightly thicker
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth +2  // 👈 extra width here
      ..color = color
      ..strokeCap = StrokeCap.square;

    final inset = borderPaint.strokeWidth / 2;
    final rect = Rect.fromLTWH(
      inset,
      inset,
      size.width - borderPaint.strokeWidth,
      size.height - borderPaint.strokeWidth,
    );

    final cellW = rect.width / columns;
    final cellH = rect.height / rows;

    canvas.saveLayer(rect, Paint());

    // 1️⃣ DRAW OUTER BORDER (BOLD)
    canvas.drawRect(rect, borderPaint);

    // 2️⃣ DRAW GRID LINES (NORMAL)
    for (int i = 1; i < columns; i++) {
      final x = rect.left + cellW * i;
      canvas.drawLine(
        Offset(x, rect.top),
        Offset(x, rect.bottom),
        gridPaint,
      );
    }

    for (int i = 1; i < rows; i++) {
      final y = rect.top + cellH * i;
      canvas.drawLine(
        Offset(rect.left, y),
        Offset(rect.right, y),
        gridPaint,
      );
    }

    // 3️⃣ CLEAR SHAPE AREA
    final clearPaint = Paint()
      ..blendMode = BlendMode.clear
      ..style = PaintingStyle.fill;

    final shapePath = buildShapePath(
      shape,
      Size(rect.width, rect.height),
      padding,
    ).shift(rect.topLeft);

    canvas.drawPath(shapePath, clearPaint);

    canvas.restore();

    // 4️⃣ SHAPE BORDER (same as grid lines)
    canvas.drawPath(shapePath, gridPaint);
  }

  @override
  bool shouldRepaint(covariant ShapePreviewPainter oldDelegate) {
    return oldDelegate.shape != shape ||
        oldDelegate.rows != rows ||
        oldDelegate.columns != columns ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

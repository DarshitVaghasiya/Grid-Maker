import 'package:flutter/material.dart';
import 'package:grid_maker/Models/slotrect_model.dart';

class RegularGridPainter extends CustomPainter {
  final int? rows;
  final int? columns;
  final List<SlotRect>? rects;
  final Color color;
  final double strokeWidth;

  RegularGridPainter({
    this.rows,
    this.columns,
    this.rects,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = color
      ..strokeWidth = strokeWidth;

    // 🔲 OUTER BORDER
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );

    // ===============================
    // 🔹 IRREGULAR GRID (RECTS)
    // ===============================
    if (rects != null && rects!.isNotEmpty) {
      for (final r in rects!) {
        final rect = Rect.fromLTWH(
          r.x * size.width,
          r.y * size.height,
          r.w * size.width,
          r.h * size.height,
        );
        canvas.drawRect(rect, paint);
      }
      return; // 🔥 IMPORTANT
    }

    // ===============================
    // 🔹 NORMAL GRID (ROWS/COLUMNS)
    // ===============================
    if (rows == null || columns == null) return;

    final cellWidth = size.width / columns!;
    final cellHeight = size.height / rows!;

    for (int i = 1; i < columns!; i++) {
      canvas.drawLine(
        Offset(cellWidth * i, 0),
        Offset(cellWidth * i, size.height),
        paint,
      );
    }

    for (int i = 1; i < rows!; i++) {
      canvas.drawLine(
        Offset(0, cellHeight * i),
        Offset(size.width, cellHeight * i),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant RegularGridPainter old) {
    return old.color != color ||
        old.strokeWidth != strokeWidth ||
        old.rows != rows ||
        old.columns != columns ||
        old.rects != rects;
  }
}

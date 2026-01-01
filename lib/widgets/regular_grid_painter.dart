import 'package:flutter/material.dart';

class RegularGridPainter extends CustomPainter {
  final int rows;
  final int columns;
  final Color color;
  final double strokeWidth;

  RegularGridPainter(
      this.rows,
      this.columns,
      this.color,
      this.strokeWidth,
      );

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final cellWidth = size.width / columns;
    final cellHeight = size.height / rows;

    // 🔹 OUTER BORDER (BOX)
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );

    // 🔹 Vertical lines
    for (int i = 1; i < columns; i++) {
      canvas.drawLine(
        Offset(cellWidth * i, 0),
        Offset(cellWidth * i, size.height),
        paint,
      );
    }

    // 🔹 Horizontal lines
    for (int i = 1; i < rows; i++) {
      canvas.drawLine(
        Offset(0, cellHeight * i),
        Offset(size.width, cellHeight * i),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant RegularGridPainter oldDelegate) {
    return oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.color != color;
  }
}

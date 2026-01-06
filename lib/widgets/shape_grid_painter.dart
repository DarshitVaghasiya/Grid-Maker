import 'package:flutter/material.dart';
import 'package:grid_maker/widgets/shape_image_clipper.dart';

class ShapeGridPainter extends CustomPainter {
  final String shape;
  final Color color;
  final double strokeWidth;
  final double padding;
  final int rows;
  final int columns;

  ShapeGridPainter(
    this.rows,
    this.columns,
    this.shape, {
    this.color = Colors.blue,
    this.strokeWidth = 2,
    this.padding = 20,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final cellWidth = size.width / columns;
    final cellHeight = size.height / rows;

    // 🔹 OUTER BORDER (BOX)
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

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
  bool shouldRepaint(covariant ShapeGridPainter oldDelegate) {
    return oldDelegate.shape != shape ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.padding != padding;
  }
}


class ShapeBorderPainter extends CustomPainter {
  final String shape;
  final Color color;
  final double strokeWidth;
  final double padding;

  ShapeBorderPainter({
    required this.shape,
    this.color = Colors.red,
    this.strokeWidth = 3,
    this.padding = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = buildShapePath(shape, size, padding);

    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ShapeBorderPainter oldDelegate) {
    return oldDelegate.shape != shape ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

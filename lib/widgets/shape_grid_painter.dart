import 'package:flutter/material.dart';
import 'package:grid_maker/widgets/shape_image_clipper.dart';

class ShapeGridPainter extends CustomPainter {
  final String shape;
  final Color color;
  final double strokeWidth;
  final double padding;

  ShapeGridPainter(
      this.shape, {
        this.color = Colors.blue,
        this.strokeWidth = 2,
        this.padding = 20,
      });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..isAntiAlias = true;

    // 🔲 OUTER SQUARE BORDER
    canvas.drawRect(
      Rect.fromLTWH(
        strokeWidth / 2,
        strokeWidth / 2,
        size.width - strokeWidth,
        size.height - strokeWidth,
      ),
      paint,
    );

    // 🔷 SHAPE BORDER
    final path = buildShapePath(
      shape,
      size,
      strokeWidth / 2 + padding, // ✅ USE PARAM
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ShapeGridPainter oldDelegate) {
    return oldDelegate.shape != shape ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.padding != padding;
  }
}

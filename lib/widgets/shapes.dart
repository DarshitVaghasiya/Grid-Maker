import 'dart:math';

import 'package:flutter/material.dart';

enum ShapeType { circle, hexagon, square, heart, diamond }

class ShapeDividerPainter extends CustomPainter {
  final ShapeType shape;
  final Color color;
  final double strokeWidth;

  ShapeDividerPainter({
    required this.shape,
    this.color = Colors.blue,
    this.strokeWidth = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final center = Offset(size.width / 2, size.height / 2);
    final s = size.width * 0.28;

    /// Outer square
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    /// Divider lines
    canvas.drawLine(
      Offset(center.dx, 0),
      Offset(center.dx, center.dy - s),
      paint,
    );

    canvas.drawLine(
      Offset(center.dx, center.dy + s),
      Offset(center.dx, size.height),
      paint,
    );

    switch (shape) {
      case ShapeType.circle:
        canvas.drawCircle(center, s, paint);
        break;

      case ShapeType.square:
        canvas.drawRect(
          Rect.fromCenter(center: center, width: s * 2, height: s * 2),
          paint,
        );
        break;

      case ShapeType.hexagon:
        final path = Path();
        for (int i = 0; i < 6; i++) {
          final a = pi / 3 * i;
          final x = center.dx + s * cos(a);
          final y = center.dy + s * sin(a);
          i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
        }
        path.close();
        canvas.drawPath(path, paint);
        break;

      case ShapeType.heart:
        final path = Path();
        path.moveTo(center.dx, center.dy + s);
        path.cubicTo(
          center.dx - s * 1.2,
          center.dy - s * 0.2,
          center.dx - s * 0.6,
          center.dy - s,
          center.dx,
          center.dy - s * 0.4,
        );
        path.cubicTo(
          center.dx + s * 0.6,
          center.dy - s,
          center.dx + s * 1.2,
          center.dy - s * 0.2,
          center.dx,
          center.dy + s,
        );
        canvas.drawPath(path, paint);
        break;

      case ShapeType.diamond:
        final path = Path()
          ..moveTo(center.dx, center.dy - s)
          ..lineTo(center.dx + s, center.dy)
          ..lineTo(center.dx, center.dy + s)
          ..lineTo(center.dx - s, center.dy)
          ..close();
        canvas.drawPath(path, paint);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class ShapeDividerBox extends StatelessWidget {
  final ShapeType shape;
  final bool selected;

  const ShapeDividerBox({
    super.key,
    required this.shape,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: ShapeDividerPainter(
        shape: shape,
        strokeWidth: selected ? 6 : 4,
        color: Colors.blue,
      ),
      size: const Size(90, 90),
    );
  }
}

class ShapeDemoPage extends StatelessWidget {
  const ShapeDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          children: const [
            ShapeDividerBox(shape: ShapeType.circle),
            ShapeDividerBox(shape: ShapeType.hexagon),
            ShapeDividerBox(shape: ShapeType.square),
            ShapeDividerBox(shape: ShapeType.heart),
            ShapeDividerBox(shape: ShapeType.diamond),
          ],
        ),
      ),
    );
  }
}

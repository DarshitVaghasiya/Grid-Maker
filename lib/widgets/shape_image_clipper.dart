import 'package:flutter/material.dart';
import 'dart:math';

class ShapeImageClipper extends CustomClipper<Path> {
  final String shape;

  ShapeImageClipper(this.shape);

  @override
  Path getClip(Size size) => buildShapePath(shape, size, 0);

  @override
  bool shouldReclip(_) => true;
}

/// ---------- SHAPE CONFIG ----------
final Map<String, double> shapeScale = {
  // circle
  'circle': 0.35,
  'circle2': 0.28,
  'circle3': 0.28,
  'circle4': 0.28,

  // diamond
  'diamond': 0.75,
  'diamond2': 0.6,
  'diamond3': 0.6,
  'diamond4': 0.75,

  // hex
  'hex': 0.75,
  'hex2': 0.6,
  'hex3': 0.6,
  'hex4': 0.75,

  // star
  'star': 0.75,
  'star2': 0.75,
  'star3': 0.75,

  // heart
  'heart': 1,
  'heart2': 1,
  'heart3': 1,
  'heart4': 1,
};

Path buildShapePath(String shape, Size size, double padding) {
  final w = size.width - padding * 2;
  final h = size.height - padding * 2;
  final ox = padding;
  final oy = padding;
  final cx = size.width / 2;
  final cy = size.height / 2;

  final path = Path();
  final scale = shapeScale[shape] ?? 0.75;

  /// 🔵 CIRCLE
  if (shape.startsWith('circle')) {
    path.addOval(
      Rect.fromCircle(center: Offset(cx, cy), radius: min(w, h) * scale),
    );
  }
  /// 🔷 DIAMOND
  else if (shape.startsWith('diamond')) {
    final hw = (w / 1.7) * scale;
    final hh = (h / 2) * scale;

    path
      ..moveTo(cx, cy - hh)
      ..lineTo(cx + hw * .85, cy)
      ..lineTo(cx, cy + hh)
      ..lineTo(cx - hw * .85, cy)
      ..close();
  }
  /// ⬡ HEXAGON
  else if (shape.startsWith('hex')) {
    final r = min(w, h) / 2 * scale;

    for (int i = 0; i < 6; i++) {
      final a = pi / 3 * i - pi / 2;
      final x = cx + cos(a) * r;
      final y = cy + sin(a) * r;
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();
  }
  /// ⭐ STAR
  else if (shape.startsWith('star')) {
    final outer = min(w, h) / 2 * scale;
    final inner = outer * 0.45;
    const points = 5;
    final step = pi / points;

    for (int i = 0; i < points * 2; i++) {
      final r = i.isEven ? outer : inner;
      final a = -pi / 2 + step * i;
      final x = cx + cos(a) * r;
      final y = cy + sin(a) * r;
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    path.close();
  }
  /// ❤️ HEART
  else if (shape.startsWith('heart')) {
    final top = oy + h * .35;
    final bottom = oy + h * .8;

    path
      ..moveTo(cx, bottom)
      ..cubicTo(ox - w * .2, oy + h * .4, ox + w * .2, oy, cx, top)
      ..cubicTo(ox + w * .8, oy, ox + w * 1.2, oy + h * .4, cx, bottom)
      ..close();
  }

  return path;
}

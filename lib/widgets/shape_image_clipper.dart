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
  'diamond4': 0.6,

  // hex
  'hex': 0.75,
  'hex2': 0.6,
  'hex3': 0.6,
  'hex4': 0.6,

  // star
  'star': 0.75,
  'star2': 0.6,
  'star3': 0.6,
  'star4': 0.6,

  // heart
  'heart': 0.85,
  'heart2': 0.75,
  'heart3': 0.75,
  'heart4': 0.75,

  // polygon
  'polygon': 0.75,
  'polygon2': 0.6,
  'polygon3': 0.6,
  'polygon4': 0.6,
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
    final sw = w * scale;
    final sh = h * scale;

    // Center offsets
    final dx = (w - sw) / 2;
    final dy = (h - sh) / 2;

    final ox2 = ox + dx;
    final oy2 = oy + dy;

    final cx2 = ox2 + sw / 2;

    final top = oy2 + sh * .35;
    final bottom = oy2 + sh * .80;

    path
      ..moveTo(cx2, bottom)
      ..cubicTo(ox2 - sw * .20, oy2 + sh * .40, ox2 + sw * .20, oy2, cx2, top)
      ..cubicTo(
        ox2 + sw * .80,
        oy2,
        ox2 + sw * 1.20,
        oy2 + sh * .40,
        cx2,
        bottom,
      )
      ..close();
  } else if (shape.startsWith('polygon')) {
    final outer = min(w, h) / 2 * scale;
    final inner = outer * 0.8;
    const points = 10;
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

  return path;
}

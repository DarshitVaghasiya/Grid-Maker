import 'package:flutter/material.dart';
import 'dart:math';

class ShapeImageClipper extends CustomClipper<Path> {
  final String shape;

  ShapeImageClipper(this.shape);

  @override
  Path getClip(Size size) {
    return buildShapePath(shape, size, 0);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}

Path buildShapePath(String shape, Size size, double padding) {
  final w = size.width - padding * 2;
  final h = size.height - padding * 2;
  final ox = padding;
  final oy = padding;

  final path = Path();

  switch (shape) {
    case "circle":
      path.addOval(Rect.fromLTWH(ox, oy, w, h));
      break;

    case "circle2":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final innerRadius = min(w, h) * 0.32;

      // 🔵 Center circle
      path.addOval(
        Rect.fromCircle(center: Offset(cx, cy), radius: innerRadius),
      );

      // ⬆️ Top line → OUTER square top touch
      path.moveTo(cx, 0);
      path.lineTo(cx, cy - innerRadius);

      // ⬇️ Bottom line → OUTER square bottom touch
      path.moveTo(cx, cy + innerRadius);
      path.lineTo(cx, size.height);

      break;

    case "circle3":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final innerRadius = min(w, h) * 0.32;

      // 🔵 Center circle
      path.addOval(
        Rect.fromCircle(center: Offset(cx, cy), radius: innerRadius),
      );

      // ⬅️ Left line → OUTER square left touch
      path.moveTo(0, cy);
      path.lineTo(cx - innerRadius, cy);

      // ➡️ Right line → OUTER square right touch
      path.moveTo(cx + innerRadius, cy);
      path.lineTo(size.width, cy);

      break;

    case "circle4":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final innerRadius = min(w, h) * 0.32;

      // 🔵 Center circle
      path.addOval(
        Rect.fromCircle(center: Offset(cx, cy), radius: innerRadius),
      );

      // ⬆️ Top
      path.moveTo(cx, 0);
      path.lineTo(cx, cy - innerRadius);

      // ⬇️ Bottom
      path.moveTo(cx, cy + innerRadius);
      path.lineTo(cx, size.height);

      // ⬅️ Left
      path.moveTo(0, cy);
      path.lineTo(cx - innerRadius, cy);

      // ➡️ Right
      path.moveTo(cx + innerRadius, cy);
      path.lineTo(size.width, cy);

      break;

    case "diamond":
      path
        ..moveTo(ox + w / 2, oy)
        ..lineTo(ox + w, oy + h / 2)
        ..lineTo(ox + w / 2, oy + h)
        ..lineTo(ox, oy + h / 2)
        ..close();
      break;

    case "diamond2":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final halfW = w / 1.8;
      // 🔷 Center diamond
      path
        ..moveTo(cx, oy)
        ..lineTo(cx + halfW * 0.85, cy)
        ..lineTo(cx, oy + h)
        ..lineTo(cx - halfW * 0.85, cy)
        ..close();

      // ⬆️ Top line → OUTER square top touch
      path.moveTo(cx, 0);
      path.lineTo(cx, oy);

      // ⬇️ Bottom line → OUTER square bottom touch
      path.moveTo(cx, oy + h);
      path.lineTo(cx, size.height);

      break;

    case "diamond3":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final halfW = w / 1.8;

      // 🔷 Center diamond
      path
        ..moveTo(cx, oy)
        ..lineTo(cx + halfW * 0.85, cy)
        ..lineTo(cx, oy + h)
        ..lineTo(cx - halfW * 0.85, cy)
        ..close();

      // ⬅️ Left line → OUTER square left touch
      path.moveTo(0, cy);
      path.lineTo(cx - halfW * 0.85, cy);

      // ➡️ Right line → OUTER square right touch
      path.moveTo(cx + halfW * 0.85, cy);
      path.lineTo(size.width, cy);

      break;

    case "diamond4":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final halfW = w / 1.8;

      // 🔷 Center diamond
      path
        ..moveTo(cx, oy)
        ..lineTo(cx + halfW * 0.85, cy)
        ..lineTo(cx, oy + h)
        ..lineTo(cx - halfW * 0.85, cy)
        ..close();

      // ⬆️ Top
      path.moveTo(cx, 0);
      path.lineTo(cx, oy);

      // ⬇️ Bottom
      path.moveTo(cx, oy + h);
      path.lineTo(cx, size.height);

      // ⬅️ Left
      path.moveTo(0, cy);
      path.lineTo(cx - halfW * 0.85, cy);

      // ➡️ Right
      path.moveTo(cx + halfW * 0.85, cy);
      path.lineTo(size.width, cy);

      break;

    case "hex":
      for (int i = 0; i < 6; i++) {
        final angle = pi / 3 * i;
        final x = ox + w / 2 + cos(angle) * w / 2;
        final y = oy + h / 2 + sin(angle) * h / 2;
        i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      path.close();
      break;

    case "hex2":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final radius = min(w, h) / 2 * 0.75;

      // ⬡ Center hexagon
      for (int i = 0; i < 6; i++) {
        final angle = pi / 3 * i - pi / 2; // flat top
        final x = cx + cos(angle) * radius;
        final y = cy + sin(angle) * radius;
        i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      path.close();

      // ⬆️ Top line → OUTER square top touch
      path.moveTo(cx, 0);
      path.lineTo(cx, cy - radius);

      // ⬇️ Bottom line → OUTER square bottom touch
      path.moveTo(cx, cy + radius);
      path.lineTo(cx, size.height);

      break;

    case "hex3":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final radius = min(w, h) / 2 * 0.75;
      final sideOffset = radius * cos(pi / 6); // 0.866 * radius

      // ⬡ Center hexagon (flat top)
      for (int i = 0; i < 6; i++) {
        final angle = pi / 3 * i - pi / 2;
        final x = cx + cos(angle) * radius;
        final y = cy + sin(angle) * radius;
        i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      path.close();

      // ⬅️ Left line → OUTER square left touch
      path.moveTo(0, cy);
      path.lineTo(cx - sideOffset, cy);

      // ➡️ Right line → OUTER square right touch
      path.moveTo(cx + sideOffset, cy);
      path.lineTo(size.width, cy);

      break;

    case "hex4":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final radius = min(w, h) / 2 * 0.75;
      final sideOffset = radius * cos(pi / 6); // 0.866 * radius

      // ⬡ Center hexagon (flat top)
      for (int i = 0; i < 6; i++) {
        final angle = pi / 3 * i - pi / 2;
        final x = cx + cos(angle) * radius;
        final y = cy + sin(angle) * radius;
        i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      path.close();

      // ⬆️ Top
      path.moveTo(cx, 0);
      path.lineTo(cx, cy - radius);

      // ⬇️ Bottom
      path.moveTo(cx, cy + radius);
      path.lineTo(cx, size.height);

      // ⬅️ Left
      path.moveTo(0, cy);
      path.lineTo(cx - sideOffset, cy);

      // ➡️ Right
      path.moveTo(cx + sideOffset, cy);
      path.lineTo(size.width, cy);

      break;

    case "heart":
      path.moveTo(ox + w / 2, oy + h * .8);
      path.cubicTo(
        ox - w * .2,
        oy + h * .4,
        ox + w * .2,
        oy,
        ox + w / 2,
        oy + h * .35,
      );
      path.cubicTo(
        ox + w * .8,
        oy,
        ox + w * 1.2,
        oy + h * .4,
        ox + w / 2,
        oy + h * .8,
      );
      break;

    case "heart2":
      final cx = size.width / 2;

      final heartTop = oy + h * 0.35;
      final heartBottom = oy + h * 0.8;

      // ❤️ Center heart
      path.moveTo(cx, heartBottom);
      path.cubicTo(ox - w * 0.2, oy + h * 0.4, ox + w * 0.2, oy, cx, heartTop);
      path.cubicTo(
        ox + w * 0.8,
        oy,
        ox + w * 1.2,
        oy + h * 0.4,
        cx,
        heartBottom,
      );
      path.close();

      // ⬆️ Top line → EXACT heart top touch
      path.moveTo(cx, 0);
      path.lineTo(cx, heartTop);

      // ⬇️ Bottom line → EXACT heart bottom touch
      path.moveTo(cx, heartBottom);
      path.lineTo(cx, size.height);

      break;

    case "heart3":
      final cx = size.width / 2;

      final heartTop = oy + h * 0.35;
      final heartBottom = oy + h * 0.8;
      final heartMidY = oy + h * 0.5;

      final heartLeft = ox + w * 0.155;
      final heartRight = ox + w * 0.845;

      // ❤️ Heart
      path.moveTo(cx, heartBottom);
      path.cubicTo(ox - w * 0.2, oy + h * 0.4, ox + w * 0.2, oy, cx, heartTop);
      path.cubicTo(
        ox + w * 0.8,
        oy,
        ox + w * 1.2,
        oy + h * 0.4,
        cx,
        heartBottom,
      );
      path.close();

      // ⬅️ Left line → EXACT heart touch
      path.moveTo(0, heartMidY);
      path.lineTo(heartLeft, heartMidY);

      // ➡️ Right line → EXACT heart touch
      path.moveTo(heartRight, heartMidY);
      path.lineTo(size.width, heartMidY);

      break;

    case "heart4":
      final cx = size.width / 2;

      // Heart key points (tuned for exact touch)
      final heartTop = oy + h * 0.35;
      final heartBottom = oy + h * 0.8;
      final heartMidY = oy + h * 0.5;

      final heartLeft = ox + w * 0.155;
      final heartRight = ox + w * 0.845;

      // ❤️ Heart
      path.moveTo(cx, heartBottom);
      path.cubicTo(ox - w * 0.2, oy + h * 0.4, ox + w * 0.2, oy, cx, heartTop);
      path.cubicTo(
        ox + w * 0.8,
        oy,
        ox + w * 1.2,
        oy + h * 0.4,
        cx,
        heartBottom,
      );
      path.close();

      // ⬆️ Top line
      path.moveTo(cx, 0);
      path.lineTo(cx, heartTop);

      // ⬇️ Bottom line
      path.moveTo(cx, heartBottom);
      path.lineTo(cx, size.height);

      // ⬅️ Left line
      path.moveTo(0, heartMidY);
      path.lineTo(heartLeft, heartMidY);

      // ➡️ Right line
      path.moveTo(heartRight, heartMidY);
      path.lineTo(size.width, heartMidY);

      break;

    case "star":
      final cx = ox + w / 2;
      final cy = oy + h / 2;

      final outerRadius = min(w, h) / 2;
      final innerRadius = outerRadius * 0.45;

      const points = 5;
      final angle = pi / points;

      for (int i = 0; i < points * 2; i++) {
        final isOuter = i.isEven;
        final r = isOuter ? outerRadius : innerRadius;
        final a = -pi / 2 + angle * i;

        final x = cx + cos(a) * r;
        final y = cy + sin(a) * r;

        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }

      path.close();

      break;

    case "star2":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final outerRadius = min(w, h) / 2;
      final innerRadius = outerRadius * 0.45;

      const points = 5;
      final angle = pi / points;

      // ⭐ Star
      for (int i = 0; i < points * 2; i++) {
        final isOuter = i.isEven;
        final r = isOuter ? outerRadius : innerRadius;
        final a = -pi / 2 + angle * i;

        final x = cx + cos(a) * r;
        final y = cy + sin(a) * r;

        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();

      // ⬆️ Top line (perfect)
      path.moveTo(cx, 0);
      path.lineTo(cx, cy - outerRadius);

      // ⬇️ Bottom line (FIXED)
      path.moveTo(cx, cy + outerRadius * 0.45);
      path.lineTo(cx, size.height);

      break;

    case "star3":
      final cx = size.width / 2;
      final cy = size.height / 2;

      final outerRadius = min(w, h) / 2;
      final innerRadius = outerRadius * 0.45;

      const points = 5;
      final angle = pi / points;

      final List<Offset> starPoints = [];

      // ⭐ Build star points
      for (int i = 0; i < points * 2; i++) {
        final isOuter = i.isEven;
        final r = isOuter ? outerRadius : innerRadius;
        final a = -pi / 2 + angle * i;

        final x = cx + cos(a) * r;
        final y = cy + sin(a) * r;

        starPoints.add(Offset(x, y));

        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();

      // 🔍 Find intersections with horizontal center line (y = cy)
      double? leftX;
      double? rightX;

      for (int i = 0; i < starPoints.length; i++) {
        final p1 = starPoints[i];
        final p2 = starPoints[(i + 1) % starPoints.length];

        // Check if edge crosses y = cy
        if ((p1.dy - cy) * (p2.dy - cy) <= 0 && p1.dy != p2.dy) {
          final t = (cy - p1.dy) / (p2.dy - p1.dy);
          final x = p1.dx + t * (p2.dx - p1.dx);

          leftX = leftX == null ? x : min(leftX, x);
          rightX = rightX == null ? x : max(rightX, x);
        }
      }

      if (leftX != null && rightX != null) {
        // ⬅️ Left line → EXACT star touch
        path.moveTo(0, cy);
        path.lineTo(leftX, cy);

        // ➡️ Right line → EXACT star touch
        path.moveTo(rightX, cy);
        path.lineTo(size.width, cy);
      }

      break;

    default:
      final cx = size.width / 2;
      final cy = size.height / 2;

      final outerRadius = min(w, h) / 2;
      final innerRadius = outerRadius * 0.45;

      const points = 5;
      final angle = pi / points;

      final List<Offset> starPoints = [];

      // ⭐ Draw star & collect points
      for (int i = 0; i < points * 2; i++) {
        final isOuter = i.isEven;
        final r = isOuter ? outerRadius : innerRadius;
        final a = -pi / 2 + angle * i;

        final x = cx + cos(a) * r;
        final y = cy + sin(a) * r;

        starPoints.add(Offset(x, y));

        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();

      double? leftX, rightX, topY, bottomY;

      // 🔍 Find intersections
      for (int i = 0; i < starPoints.length; i++) {
        final p1 = starPoints[i];
        final p2 = starPoints[(i + 1) % starPoints.length];

        // Horizontal line (y = cy)
        if ((p1.dy - cy) * (p2.dy - cy) <= 0 && p1.dy != p2.dy) {
          final t = (cy - p1.dy) / (p2.dy - p1.dy);
          final x = p1.dx + t * (p2.dx - p1.dx);

          leftX = leftX == null ? x : min(leftX, x);
          rightX = rightX == null ? x : max(rightX, x);
        }

        // Vertical line (x = cx)
        if ((p1.dx - cx) * (p2.dx - cx) <= 0 && p1.dx != p2.dx) {
          final t = (cx - p1.dx) / (p2.dx - p1.dx);
          final y = p1.dy + t * (p2.dy - p1.dy);

          topY = topY == null ? y : min(topY, y);
          bottomY = bottomY == null ? y : max(bottomY, y);
        }
      }

      // ⬆️ Top
      if (topY != null) {
        path.moveTo(cx, 0);
        path.lineTo(cx, topY);
      }

      // ⬇️ Bottom
      if (bottomY != null) {
        path.moveTo(cx, bottomY);
        path.lineTo(cx, size.height);
      }

      // ⬅️ Left
      if (leftX != null) {
        path.moveTo(0, cy);
        path.lineTo(leftX, cy);
      }

      // ➡️ Right
      if (rightX != null) {
        path.moveTo(rightX, cy);
        path.lineTo(size.width, cy);
      }
      break;
  }
  return path;
}

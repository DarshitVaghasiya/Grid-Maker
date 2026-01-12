import 'package:flutter/material.dart';

class TextItem {
  String text;
  Offset position;
  Color color;
  double fontSize;
  String fontFamily;
  bool isEditing;

  // ⭐ REQUIRED FOR DRAG, SCALE, ROTATE
  Offset startPosition = Offset.zero;
  double startScale = 1.0;
  double startRotation = 0.0;
  Offset startFocalPoint = Offset.zero;

  // ⭐ REQUIRED FOR DELETE ANIMATION
  bool isInDeleteZone = false;
  double animatedScale = 1.0;
  double opacity = 1.0;

  TextItem({
    required this.text,
    required this.position,
    this.color = Colors.black,
    this.fontSize = 22,
    this.fontFamily = 'Roboto',
    this.isEditing = false,
  });
}

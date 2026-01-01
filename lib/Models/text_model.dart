import 'package:flutter/material.dart';

class TextItem {
  String text;
  Offset position;
  Color color;
  double fontSize;
  String fontFamily;
  bool isEditing;

  TextItem({
    required this.text,
    required this.position,
    this.color = Colors.black,
    this.fontSize = 22,
    this.fontFamily = 'Roboto',
    this.isEditing = false,
  });
}

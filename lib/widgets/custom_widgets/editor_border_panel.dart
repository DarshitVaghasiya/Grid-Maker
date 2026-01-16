import 'package:flutter/material.dart';

class EditorBorderPanel extends StatelessWidget {
  final double borderWidth;
  final ValueChanged<double> onChanged;

  const EditorBorderPanel({
    super.key,
    required this.borderWidth,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, -6),
            color: Colors.black.withOpacity(0.12),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Slider(
              activeColor: Colors.blue,
              inactiveColor: Colors.blue.withOpacity(0.3),
              min: 0,
              max: 30,
              divisions: 30,
              value: borderWidth,
              label: borderWidth.toInt().toString(),
              onChanged: onChanged,
            ),
          ),
          Text(
            borderWidth.round().toString(),
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

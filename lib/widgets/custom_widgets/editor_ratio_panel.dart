import 'package:flutter/material.dart';

enum EditorRatio {
  custom,
  square,
  fiveFour,
  threeFour,
  fourThree,
  sixteenNine,
  nineSixteen,
  twoThree,
}

double aspectRatioValue(EditorRatio ratio) {
  switch (ratio) {
    case EditorRatio.square:
      return 1;
    case EditorRatio.fiveFour:
      return 5 / 4;
    case EditorRatio.threeFour:
      return 3 / 4;
    case EditorRatio.fourThree:
      return 4 / 3;
    case EditorRatio.sixteenNine:
      return 16 / 9;
    case EditorRatio.nineSixteen:
      return 9 / 16;
    case EditorRatio.twoThree:
      return 2 / 3;
    case EditorRatio.custom:
      return 1;
  }
}

class EditorRatioPanel extends StatelessWidget {
  final EditorRatio selectedRatio;
  final ValueChanged<EditorRatio> onRatioSelected;

  const EditorRatioPanel({
    super.key,
    required this.selectedRatio,
    required this.onRatioSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, -6),
            color: Colors.black.withOpacity(0.12),
          ),
        ],
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          _customItem(),
          _ratioItem(EditorRatio.square, "1:1"),
          _ratioItem(EditorRatio.fiveFour, "5:4"),
          _ratioItem(EditorRatio.threeFour, "3:4"),
          _ratioItem(EditorRatio.fourThree, "4:3"),
          _ratioItem(EditorRatio.sixteenNine, "16:9"),
          _ratioItem(EditorRatio.nineSixteen, "9:16"),
          _ratioItem(EditorRatio.twoThree, "2:3"),
        ],
      ),
    );
  }

  // ================= CUSTOM =================

  Widget _customItem() {
    final isSelected = selectedRatio == EditorRatio.custom;

    return _itemWrapper(
      isSelected: isSelected,
      onTap: () => onRatioSelected(EditorRatio.custom),
      child: Icon(
        Icons.crop_free_rounded,
        size: 22,
        color: isSelected ? Colors.blue : Colors.black87,
      ),
      label: "Free",
    );
  }

  // ================= RATIOS =================

  Widget _ratioItem(EditorRatio ratio, String label) {
    final isSelected = selectedRatio == ratio;

    return _itemWrapper(
      isSelected: isSelected,
      onTap: () => onRatioSelected(ratio),
      child: AspectRatio(
        aspectRatio: aspectRatioValue(ratio),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
      label: label,
    );
  }

  // ================= COMMON ITEM =================

  Widget _itemWrapper({
    required Widget child,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 64,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 36, child: Center(child: child)),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.blue : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'color_wheel_icon.dart';

class AppColorPicker {
  static void open({
    required BuildContext context,
    Color initialColor = Colors.red,
    required ValueChanged<Color> onSelected,
    String title = "Choose Color",
  }) {
    Color tempColor = initialColor;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.65,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Container(
                    width: 42,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 16),

                  /// TITLE
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: tempColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black12),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// QUICK COLORS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: Colors.primaries.map((color) {
                        return GestureDetector(
                          onTap: () {
                            setModalState(() => tempColor = color);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: tempColor == color ? 3 : 1,
                                color: tempColor == color
                                    ? Colors.black
                                    : Colors.black12,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// FULL PICKER
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ColorPicker(
                        pickerColor: tempColor,
                        onColorChanged: (color) {
                          setModalState(() => tempColor = color);
                        },
                        enableAlpha: false,
                        displayThumbColor: true,
                        pickerAreaHeightPercent: 0.55,
                      ),
                    ),
                  ),

                  /// ACTIONS
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.black),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                "Cancel",
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: tempColor,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                onSelected(tempColor);
                                Navigator.pop(context);
                              },
                              child: const Text(
                                "Apply",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class EditorColorPanel extends StatelessWidget {
  final Color? selectedColor;
  final ValueChanged<Color?> onColorSelected;

  const EditorColorPanel({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
  });

  static const List<Color> colors = [
   // Colors.black,
    Colors.white,
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.lightBlue,
    Colors.cyan,
    Colors.teal,
    Colors.green,
    Colors.lime,
    Colors.yellow,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
    Colors.grey,
  ];

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return _panelWrapper(
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: colors.length + 2,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (_, index) {
          /// 🎨 COLOR WHEEL
          if (index == 0) {
            return _iconItem(
              icon: const ColorWheelIcon(size: 40),
              onTap: () {
                AppColorPicker.open(
                  context: context,
                  initialColor: selectedColor ?? Colors.white,
                  title: "Choose Border Color",
                  onSelected: (color) {
                    onColorSelected(color);
                  },
                );
              },

              selected: false,
            );
          }

          /// 🚫 NO COLOR
          if (index == 1) {
            return _iconItem(
              icon: const Icon(Icons.block, size: 45,color: Colors.white,),
              onTap: () => onColorSelected(null),
              selected: selectedColor == null,
            );
          }

          /// PRESET COLORS
          final color = colors[index - 2];
          return _colorItem(color: color, selected: selectedColor == color);
        },
      ),
    );
  }

  Widget _iconItem({
    required Widget icon,
    required VoidCallback onTap,
    bool selected = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
         // color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.blue.withOpacity(0.25),
                  ),
                ]
              : [],
        ),
        child: Center(child: icon),
      ),
    );
  }

  Widget _colorItem({required Color color, bool selected = false}) {
    return GestureDetector(
      onTap: () => onColorSelected(color),
      child: SizedBox(
        width: 45,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? Colors.blue : Colors.black12,
                width: selected ? 3 : 1,
              ),
              boxShadow: selected
                  ? [
                      BoxShadow(
                        blurRadius: 8,
                        color: Colors.blue.withOpacity(0.35),
                      ),
                    ]
                  : [],
            ),
          ),
        ),
      ),
    );
  }

  Widget _panelWrapper({required Widget child}) {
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
      child: child,
    );
  }
}

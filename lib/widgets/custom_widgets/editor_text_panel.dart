import 'package:flutter/material.dart';
import 'editor_color_panel.dart';

enum TextPanelMode { tools, size, font }

enum KFonts {
  robotoCondensed,
  montserrat,
  poppins,
  playfairDisplay,
  lobster,
  oswald,
  audiowide,
  condiment,
  dancingScript,
  dMSerifText,
  fleurDeLeah,
  knewave,
  monsieurLaDoulaise,
  rubikGemstones,
  zenDots,
}

class EditorTextPanel extends StatefulWidget {
  final VoidCallback onAddText;
  final ValueChanged<Color> onTextColor;
  final ValueChanged<double>? onFontSizeChanged;
  final ValueChanged<String>? onFontChanged;
  final double initialFontSize;

  const EditorTextPanel({
    super.key,
    required this.onAddText,
    required this.onTextColor,
    this.onFontSizeChanged,
    this.onFontChanged,
    this.initialFontSize = 22,
  });

  @override
  State<EditorTextPanel> createState() => _EditorTextPanelState();
}

class _EditorTextPanelState extends State<EditorTextPanel> {
  TextPanelMode mode = TextPanelMode.tools;
  late double fontSize;

  @override
  void initState() {
    super.initState();
    fontSize = widget.initialFontSize;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: switch (mode) {
        TextPanelMode.tools => _buildTools(),
        TextPanelMode.size => _buildFontSizeSlider(),
        TextPanelMode.font => _buildFontPicker(),
      },
    );
  }

  // 🟢 TOOL BUTTONS
  Widget _buildTools() {
    return _panelContainer(
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _TextToolItem(
            icon: Icons.add,
            label: "Add Text",
            onTap: widget.onAddText,
          ),

          _TextToolItem(
            icon: Icons.format_color_text_rounded,
            label: "Font Color",
            onTap: () {
              AppColorPicker.open(
                context: context,
                title: "Choose Font Color",
                onSelected: widget.onTextColor,
              );
            },
          ),

          _TextToolItem(
            icon: Icons.font_download_rounded,
            label: "Font Style",
            onTap: () {
              setState(() => mode = TextPanelMode.font);
            },
          ),

          _TextToolItem(
            icon: Icons.format_size_rounded,
            label: "Font Size",
            onTap: () {
              setState(() => mode = TextPanelMode.size);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFontPicker() {
    return _panelContainer(
      ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: KFonts.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final font = KFonts.values[index].name;

          return GestureDetector(
            onTap: () {
              widget.onFontChanged?.call(font);

             /* setState(() {
                mode = TextPanelMode.tools;
              });*/
            },
            child: SizedBox(
              width: 70,
              child: Center(
                child: Text(
                  'Aa',
                  style: TextStyle(
                    fontFamily: font,
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // 🔠 FONT SIZE SLIDER
  Widget _buildFontSizeSlider() {
    return _panelContainer(
      Row(
        children: [
          Expanded(
            child: Slider(
              min: 10,
              max: 72,
              divisions: 72,
              value: fontSize,
              label: fontSize.toInt().toString(),
              onChanged: (v) {
                setState(() => fontSize = v);
                widget.onFontSizeChanged?.call(v);
              },
            ),
          ),
          Text(
            fontSize.round().toString(),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  // 📦 COMMON CONTAINER
  Widget _panelContainer(Widget child) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 16),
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
      child: child,
    );
  }
}

class _TextToolItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _TextToolItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 24),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

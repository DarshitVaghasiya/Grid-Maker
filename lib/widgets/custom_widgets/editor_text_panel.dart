import 'package:flutter/material.dart';
import 'editor_color_panel.dart';

enum TextPanelMode { tools, size, font, sticker }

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
  final ValueChanged<String>? onStickerSelected;

  const EditorTextPanel({
    super.key,
    required this.onAddText,
    required this.onTextColor,
    this.onFontSizeChanged,
    this.onFontChanged,
    this.initialFontSize = 22,
    this.onStickerSelected,
  });

  @override
  State<EditorTextPanel> createState() => _EditorTextPanelState();
}

class _EditorTextPanelState extends State<EditorTextPanel> {
  TextPanelMode mode = TextPanelMode.tools;
  late double fontSize;

  void _openStickerPicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.8, // Half screen
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: _buildStickerGrid(),
          ),
        );
      },
    );
  }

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
        TextPanelMode.sticker => _buildStickerGrid(),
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
          _TextToolItem(
            icon: Icons.collections_bookmark_outlined,
            label: "Stickers",
            onTap: () {
              _openStickerPicker();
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
              activeColor: Colors.blue,
              inactiveColor: Colors.blue.withOpacity(0.3),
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
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStickerGrid() {
    final stickers = [
      "assets/stickers/s14.png",
      "assets/stickers/s2.png",
      "assets/stickers/s34.png",
      "assets/stickers/s16.png",
      "assets/stickers/s35.png",
      "assets/stickers/s4.png",
      "assets/stickers/s30.png",
      "assets/stickers/s6.png",
      "assets/stickers/s9.png",
      "assets/stickers/s10.png",
      "assets/stickers/s11.png",
      "assets/stickers/s20.png",
      "assets/stickers/s12.png",
      "assets/stickers/s13.png",
      "assets/stickers/s1.png",
      "assets/stickers/s15.png",
      "assets/stickers/s28.png",
      "assets/stickers/s17.png",
      "assets/stickers/s37.png",
      "assets/stickers/s19.png",
      "assets/stickers/s40.png",
      "assets/stickers/s21.png",
      "assets/stickers/s39.png",
      "assets/stickers/s23.png",
      "assets/stickers/s5.png",
      "assets/stickers/s25.png",
      "assets/stickers/s18.png",
      "assets/stickers/s26.png",
      "assets/stickers/s27.png",
      "assets/stickers/s22.png",
      "assets/stickers/s29.png",
      "assets/stickers/s3.png",
      "assets/stickers/s31.png",
      "assets/stickers/s32.png",
      "assets/stickers/s33.png",
      "assets/stickers/s7.png",
      "assets/stickers/s36.png",
      "assets/stickers/s24.png",
      "assets/stickers/s38.png",
    ];

    return GridView.builder(
      itemCount: stickers.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, // 4 stickers per row
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            widget.onStickerSelected?.call(stickers[index]);
            Navigator.pop(context);
          },
          child: Image.asset(stickers[index]),
        );
      },
    );
  }

  // 📦 COMMON CONTAINER
  Widget _panelContainer(Widget child) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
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
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 24, color: Colors.black),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

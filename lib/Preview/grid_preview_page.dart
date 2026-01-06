import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:grid_maker/Models/text_model.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_text_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/textfield.dart';
import 'package:grid_maker/widgets/irregular_grid_image.dart';
import 'package:grid_maker/widgets/regular_grid_image.dart';
import 'package:grid_maker/widgets/regular_grid_painter.dart';
import 'package:grid_maker/widgets/shape_grid_painter.dart';
import 'package:grid_maker/widgets/shape_image_clipper.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:image_picker/image_picker.dart';

import 'package:grid_maker/Models/grid_type.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_border_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_color_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_grid_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_ratio_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_tab_bar.dart';

class GridPreviewPage extends StatefulWidget {
  final GridItem gridItem;

  const GridPreviewPage({super.key, required this.gridItem});

  @override
  State<GridPreviewPage> createState() => _GridPreviewPageState();
}

class _GridPreviewPageState extends State<GridPreviewPage> {
  final GlobalKey _previewKey = GlobalKey();
  final ImagePicker _picker = ImagePicker();

  File? topImage;
  File? centerImage;
  File? bottomImage;

  File? shapeImage;
  EditorTab selectedTab = EditorTab.none;
  EditorRatio selectedRatio = EditorRatio.square;
  Color borderColor = Colors.grey;
  double borderWidth = 2.0;
  bool _showGridControls = true;
  late GridItem selectedGrid;
  late TransformationController _shapeController;
  double shapeRotation = 0.0;
  int regularImageCount = 0;
  String overlayText = "Text Here";
  Offset textPosition = Offset.zero;
  bool showText = false;
  List<TextItem> textItems = [];
  TextItem? selectedText;

  @override
  void initState() {
    super.initState();
    selectedGrid = widget.gridItem;
    _shapeController = TransformationController();
  }

  // ================= IMAGE PICKERS =================

  Future<void> pickPartImage(String part) async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null || !mounted) return;

    setState(() {
      if (part == "top") topImage = File(picked.path);
      if (part == "center") centerImage = File(picked.path);
      if (part == "bottom") bottomImage = File(picked.path);
    });
  }

  Future<void> pickShapeImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null && mounted) {
      setState(() => shapeImage = File(picked.path));
    }
  }

  void showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  // ================= SAVE IMAGE =================

  Future<void> _saveToGallery() async {
    if (selectedGrid.kind == GridKind.regular) {
      final total = selectedGrid.slots;

      if (regularImageCount < total) {
        showSnack("Please add all images first 📷");
        return;
      }
    }
    if (selectedGrid.kind == GridKind.shape && shapeImage == null) {
      showSnack("Please select an image first 📷");
      return;
    }

    try {
      setState(() => _showGridControls = false);

      // ⏳ wait for UI to fully update
      await Future.delayed(const Duration(milliseconds: 300));

      final boundary =
          _previewKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;

      if (boundary == null) {
        showSnack("Capture failed ❌");
        return;
      }

      final ui.Image image = await boundary.toImage(pixelRatio: 3.5);

      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      if (byteData == null) {
        showSnack("Image convert failed ❌");
        return;
      }

      final Uint8List pngBytes = byteData.buffer.asUint8List();

      final result = await ImageGallerySaverPlus.saveImage(
        pngBytes,
        name: "grid_${DateTime.now().millisecondsSinceEpoch}",
        quality: 100,
      );

      if (result['isSuccess'] == true) {
        showSnack("Image saved");
      } else {
        showSnack("Save failed ❌");
      }
    } catch (e) {
      debugPrint("SAVE ERROR: $e");
      showSnack("Something went wrong ❌");
    } finally {
      if (mounted) {
        setState(() => _showGridControls = true);
      }
    }
  }

  void _editText(TextItem item) {
    setState(() {
      for (final t in textItems) {
        t.isEditing = false;
      }
      item.isEditing = true;
      selectedText = item; // ⭐ IMPORTANT
    });
  }

  void _addNewText() {
    setState(() {
      final item = TextItem(
        text: "Text Here",
        position: const Offset(120, 120),
      );
      textItems.add(item);

      // auto select new text
      selectedText = item;
      item.isEditing = true;
    });
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFFF2F3F7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFFF2F3F7),
        centerTitle: true,
        title: const Text(
          "Grid Preview",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.check), onPressed: _saveToGallery),
        ],
      ),
      body: Column(
        children: [
          // ================= PREVIEW =================
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: RepaintBoundary(
                  key: _previewKey,
                  child: AspectRatio(
                    aspectRatio: aspectRatioValue(selectedRatio),
                    child: Container(
                      color: Colors.white,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Container(color: Colors.white),

                          if (selectedGrid.kind == GridKind.regular &&
                              selectedGrid.layout == null)
                            RegularGridImage(
                              rows: selectedGrid.rows!,
                              columns: selectedGrid.columns!,
                              showControls: _showGridControls,
                              onImageCountChanged: (count) {
                                setState(() => regularImageCount = count);
                              },
                            ),

                          if (selectedGrid.kind == GridKind.regular &&
                              selectedGrid.layout != null)
                            IrregularGridImage(
                              rects: selectedGrid.layout!.rects,
                              showControls: _showGridControls,
                              onImageCountChanged: (count) {
                                setState(() => regularImageCount = count);
                              },
                            ),

                          IgnorePointer(
                            child: CustomPaint(
                              painter: selectedGrid.kind == GridKind.regular
                                  ? RegularGridPainter(
                                      rows: selectedGrid.layout == null
                                          ? selectedGrid.rows
                                          : null,
                                      columns: selectedGrid.layout == null
                                          ? selectedGrid.columns
                                          : null,
                                      rects: selectedGrid.layout?.rects,
                                      color: borderColor,
                                      strokeWidth: borderWidth,
                                    )
                                  : ShapeGridPainter(
                                      selectedGrid.rows!,
                                      selectedGrid.columns!,
                                      selectedGrid.shape!,
                                      color: borderColor,
                                      strokeWidth: borderWidth,
                                      padding: 20,
                                    ),
                            ),
                          ),

                          if (selectedGrid.kind == GridKind.shape)
                            RegularGridImage(
                              rows: selectedGrid.rows!,
                              columns: selectedGrid.columns!,
                              showControls: _showGridControls,
                              onImageCountChanged: (count) {
                                setState(() => regularImageCount = count);
                              },
                            ),

                          if (selectedGrid.kind == GridKind.shape)
                            GestureDetector(
                              onTap: pickShapeImage,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  // 🖼 SHAPE IMAGE (CIRCLE / DIAMOND / HEX / HEART / STAR)
                                  buildShapeImage(
                                    shape: selectedGrid.shape!,
                                    borderWidth: borderWidth,
                                    shapeImage: shapeImage,
                                  ),
                                  IgnorePointer(
                                    child: CustomPaint(
                                      painter: ShapeBorderPainter(
                                        shape: selectedGrid.shape!,
                                        color: borderColor,
                                        strokeWidth: borderWidth,
                                        padding: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ...textItems.map((item) {
                            return Positioned(
                              left: item.position.dx,
                              top: item.position.dy,
                              child: FractionalTranslation(
                                translation: const Offset(-0.5, 0),
                                child: GestureDetector(
                                  onTap: () => _editText(item),
                                  onPanUpdate: (d) {
                                    setState(() {
                                      item.position += d.delta;
                                    });
                                  },
                                  child: item.isEditing
                                      ? EditableTextField(
                                          item: item,
                                          onDone: () {
                                            setState(() {
                                              item.isEditing = false;
                                            });
                                          },
                                          onDelete: () {
                                            setState(() {
                                              textItems.remove(item);
                                              if (selectedText == item) {
                                                selectedText = null;
                                              }
                                            });
                                          },
                                        )
                                      : Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          child: Text(
                                            item.text,
                                            style: TextStyle(
                                              fontSize: item.fontSize,
                                              fontFamily: item.fontFamily,
                                              fontWeight: FontWeight.w600,
                                              color: item.color,
                                            ),
                                          ),
                                        ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ================= BOTTOM EDITOR (FIXED HEIGHT) =================
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: selectedTab == EditorTab.grid
                ? EditorGridPanel(
                    selectedGrid: selectedGrid,
                    onGridSelected: (item) {
                      setState(() {
                        selectedGrid = item;
                      });
                    },
                  )
                : selectedTab == EditorTab.color
                ? EditorColorPanel(
                    key: const ValueKey('color'),
                    selectedColor: borderColor,
                    onColorSelected: (color) {
                      setState(() => borderColor = color ?? Colors.grey);
                    },
                  )
                : selectedTab == EditorTab.text
                ? EditorTextPanel(
                    onAddText: _addNewText,
                    onTextColor: (color) {
                      if (selectedText == null) return;
                      setState(() => selectedText!.color = color);
                    },
                    initialFontSize: selectedText?.fontSize ?? 22,
                    onFontSizeChanged: (size) {
                      if (selectedText == null) return;
                      setState(() => selectedText!.fontSize = size);
                    },
                    onFontChanged: (font) {
                      if (selectedText == null) return;
                      setState(() => selectedText!.fontFamily = font);
                    },
                  )
                : selectedTab == EditorTab.border
                ? EditorBorderPanel(
                    key: const ValueKey('border'),
                    borderWidth: borderWidth,
                    onChanged: (v) {
                      setState(() => borderWidth = v);
                    },
                  )
                : selectedTab == EditorTab.ratio
                ? EditorRatioPanel(
                    key: const ValueKey('ratio'),
                    selectedRatio: selectedRatio,
                    onRatioSelected: (r) {
                      setState(() => selectedRatio = r);
                    },
                  )
                : const SizedBox(),
          ),

          EditorTabBar(
            selectedTab: selectedTab,
            onTabChanged: (tab) {
              setState(() {
                // 🟢 TEXT = always ADD NEW
                if (selectedTab == tab) {
                  selectedTab = EditorTab.none; // keep active
                  return;
                } else {
                  selectedTab = tab;
                }
              });
            },
          ),
        ],
      ),
    );
  }

  Widget buildShapeImage({
    required String shape,
    required double borderWidth,
    required File? shapeImage,
  }) {
    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;
          const double shapePadding = 20;

          final double imageWidth =
              size.width - (borderWidth * 2) - (shapePadding * 2);
          final double imageHeight =
              size.height - (borderWidth * 2) - (shapePadding * 2);

          final Widget imageContent = GestureDetector(
            onTap: pickShapeImage, // ✅ gallery pick here
            child: shapeImage != null
                ? Image.file(shapeImage, fit: BoxFit.contain)
                : Container(
                    color: Colors.grey.shade50,
                    child: const Center(
                      child: Icon(
                        Icons.add_photo_alternate_rounded,
                        size: 36,
                        color: Colors.blue,
                      ),
                    ),
                  ),
          );

          // 🔷 OTHER SHAPES
          return SizedBox(
            width: imageWidth,
            height: imageHeight,
            child: ClipPath(
              clipper: ShapeImageClipper(shape),
              child: InteractiveViewer(
                transformationController: _shapeController,
                minScale: 0.5,
                maxScale: 5,
                panEnabled: true,
                scaleEnabled: true,
                child: Transform.rotate(
                  angle: shapeRotation,
                  child: imageContent,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

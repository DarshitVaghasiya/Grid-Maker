import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:grid_maker/Models/grid_type.dart';
import 'package:grid_maker/Models/sticker_model.dart';
import 'package:grid_maker/Models/text_model.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_border_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_color_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_grid_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_ratio_panel.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_tab_bar.dart';
import 'package:grid_maker/widgets/custom_widgets/editor_text_panel.dart';
import 'package:grid_maker/widgets/irregular_grid_image.dart';
import 'package:grid_maker/widgets/regular_grid_image.dart';
import 'package:grid_maker/widgets/regular_grid_painter.dart';
import 'package:grid_maker/widgets/shape_grid_painter.dart';
import 'package:grid_maker/widgets/shape_image_clipper.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:image_picker/image_picker.dart';

class GridPreviewPage extends StatefulWidget {
  final GridItem gridItem;

  const GridPreviewPage({super.key, required this.gridItem});

  @override
  State<GridPreviewPage> createState() => _GridPreviewPageState();
}

class _GridPreviewPageState extends State<GridPreviewPage> {
  final GlobalKey _previewKey = GlobalKey();
  final GlobalKey _deleteButtonKey = GlobalKey();
  final ImagePicker _picker = ImagePicker();
  final double _deleteSize = 90;

  late GridItem selectedGrid;
  late TransformationController _shapeController;

  File? shapeImage;
  EditorTab selectedTab = EditorTab.none;
  EditorRatio selectedRatio = EditorRatio.square;
  Color borderColor = Colors.grey;
  double borderWidth = 2.0;
  bool _showGridControls = true;
  double shapeRotation = 0.0;
  int regularImageCount = 0;
  List<TextItem> textItems = [];
  TextItem? selectedText;
  Color backgroundColor = Colors.white;
  List<StickerItem> stickers = [];
  bool _showDeleteZone = false;
  Rect _deleteArea = Rect.zero;
  bool _firstMessageShown = false;

  @override
  void initState() {
    super.initState();
    selectedGrid = widget.gridItem;
    _shapeController = TransformationController();
  }

  // ================= LOGIC & HANDLERS =================

  Future<void> _pickShapeImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null || !mounted) return;

    setState(() {
      shapeImage = File(picked.path);
      if (selectedGrid.kind == GridKind.shape &&
          selectedGrid.slots == 1 &&
          !_firstMessageShown) {
        _firstMessageShown = true;
        _showCenterBanner("Double tap on image to change");
      }
    });
  }

  void _onRegularImageCountChanged(int count) {
    setState(() {
      regularImageCount = count;
      bool allRegularFilled =
          selectedGrid.kind == GridKind.regular &&
          regularImageCount == selectedGrid.slots;
      bool allShapeFilled =
          selectedGrid.kind == GridKind.shape &&
          selectedGrid.slots > 1 &&
          shapeImage != null &&
          regularImageCount == selectedGrid.slots - 1;

      if ((allRegularFilled || allShapeFilled) && !_firstMessageShown) {
        _firstMessageShown = true;
        _showCenterBanner("Double tap on image to change");
      }
    });
  }

  Future<void> _saveToGallery() async {
    final totalSlots = selectedGrid.slots;
    int filledSlots = 0;

    if (selectedGrid.kind == GridKind.shape) {
      if (shapeImage == null) {
        _showSnack("Please select all images 📷");
        return;
      }
      filledSlots = (totalSlots == 1) ? 1 : 1 + regularImageCount;
    } else {
      filledSlots = regularImageCount;
    }

    if (filledSlots < totalSlots) {
      _showSnack("Please select all images 📷");
      return;
    }

    try {
      setState(() => _showGridControls = false);
      await Future.delayed(const Duration(milliseconds: 300));

      final boundary =
          _previewKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) throw Exception("Capture boundary not found.");

      final ui.Image image = await boundary.toImage(pixelRatio: 3.5);
      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (byteData == null) throw Exception("Image conversion failed.");

      final result = await ImageGallerySaverPlus.saveImage(
        byteData.buffer.asUint8List(),
        name: "grid_${DateTime.now().millisecondsSinceEpoch}",
        quality: 100,
      );

      _showSnack(result['isSuccess'] == true ? "Image saved" : "Save failed ❌");
    } catch (e) {
      debugPrint("SAVE ERROR: $e");
      _showSnack("Something went wrong ❌");
    } finally {
      if (mounted) setState(() => _showGridControls = true);
    }
  }

  void _addNewText() {
    setState(() {
      final item = TextItem(
        text: "Text Here",
        fontSize: 30,
        position: const Offset(120, 120),
      );
      textItems.add(item);
      selectedText = item;
      item.isEditing = true;
    });
  }

  void _addSticker(String path) {
    setState(() {
      stickers.add(StickerItem(path: path, position: const Offset(150, 150)));
    });
  }

  /// Calculates the delete area on the screen.
  void _calculateDeleteArea() {
    if (_deleteButtonKey.currentContext == null || !mounted) return;
    final RenderBox rootBox = context.findRenderObject() as RenderBox;
    final RenderBox deleteBox =
        _deleteButtonKey.currentContext!.findRenderObject() as RenderBox;
    final deleteGlobalPos = deleteBox.localToGlobal(
      Offset.zero,
      ancestor: rootBox,
    );
    _deleteArea = Rect.fromLTWH(
      deleteGlobalPos.dx,
      deleteGlobalPos.dy,
      _deleteSize,
      _deleteSize,
    );
  }

  /// Handles scale updates for both stickers and text to determine if they are in the delete zone.
  bool _handleScaleUpdate(BuildContext itemContext) {
    final RenderBox box = itemContext.findRenderObject() as RenderBox;
    final Offset center = box.localToGlobal(box.paintBounds.center);
    return _deleteArea.contains(center);
  }

  // ================= UI HELPERS =================

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  void _showCenterBanner(String message) {
    OverlayEntry? entry;
    entry = OverlayEntry(
      builder: (context) => Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFC107),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepOrange),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.touch_app, color: Colors.black87, size: 22),
                const SizedBox(width: 10),
                Text(
                  message,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    Overlay.of(context).insert(entry);
    Future.delayed(const Duration(seconds: 3)).then((_) => entry?.remove());
  }

  // ================= BUILD METHODS =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFFF4F5F9),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF4F5F9),
        scrolledUnderElevation: 0,
        centerTitle: true,
        shadowColor: Colors.black.withOpacity(0.1),
        surfaceTintColor: Colors.transparent,

        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),

        title: Text(
          "Grid Preview",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: Colors.grey.shade900,
          ),
        ),

        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12, top: 4, bottom: 4),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.check, color: Colors.white),
              onPressed: _saveToGallery,
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(child: _buildPreviewContent()), // new wrapper
          _buildBottomEditor(),
          EditorTabBar(
            selectedTab: selectedTab,
            onTabChanged: (tab) => setState(
              () => selectedTab = (selectedTab == tab) ? EditorTab.none : tab,
            ),
          ),
        ],
      ),
    );
  }

  /// The main preview area including the RepaintBoundary.
  Widget _buildPreviewContent() {
    return Center(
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
                  Container(color: backgroundColor),
                  ..._buildGridLayers(),
                  ..._buildInteractiveItems(),
                  if (_showDeleteZone) _buildDeleteZone(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the various grid and image layers based on the selected grid type.
  List<Widget> _buildGridLayers() {
    final isRegularGrid = selectedGrid.kind == GridKind.regular;
    final hasRegularLayout = selectedGrid.layout != null;

    return [
      if (isRegularGrid)
        hasRegularLayout
            ? IrregularGridImage(
                rects: selectedGrid.layout!.rects,
                showControls: _showGridControls,
                onImageCountChanged: _onRegularImageCountChanged,
              )
            : RegularGridImage(
                rows: selectedGrid.rows!,
                columns: selectedGrid.columns!,
                showControls: _showGridControls,
                onImageCountChanged: _onRegularImageCountChanged,
              ),

      IgnorePointer(
        child: CustomPaint(
          painter: isRegularGrid
              ? RegularGridPainter(
                  rows: hasRegularLayout ? null : selectedGrid.rows,
                  columns: hasRegularLayout ? null : selectedGrid.columns,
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

      if (selectedGrid.kind == GridKind.shape) ...[
        if (selectedGrid.rows! * selectedGrid.columns! > 1)
          RegularGridImage(
            rows: selectedGrid.rows!,
            columns: selectedGrid.columns!,
            showControls: _showGridControls,
            onImageCountChanged: _onRegularImageCountChanged,
          ),

        _buildShapeImage(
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
    ];
  }

  /// Builds the list of draggable and scalable text and sticker widgets.
  List<Widget> _buildInteractiveItems() {
    return [
      ...textItems.map(
        (item) => Builder(builder: (c) => _buildTextItem(c, item)),
      ),
      ...stickers.map((s) => Builder(builder: (c) => _buildStickerItem(c, s))),
    ];
  }

  /// Builds a single draggable and editable text item.
  Widget _buildTextItem(BuildContext textContext, TextItem item) {
    return Positioned(
      left: item.position.dx,
      top: item.position.dy,
      child: GestureDetector(
        onScaleStart: (details) {
          setState(() {
            _showDeleteZone = true;
            item.startPosition = item.position;
            item.startFocalPoint = details.focalPoint;
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => _calculateDeleteArea(),
            );
          });
        },
        onScaleUpdate: (details) {
          setState(() {
            item.position =
                item.startPosition +
                (details.focalPoint - item.startFocalPoint);
            item.animatedScale = (1.0 * details.scale).clamp(0.4, 2.0);
            item.isInDeleteZone = _handleScaleUpdate(textContext);

            // Further shrink animation when near/in delete zone
            final dist =
                (_deleteArea.center -
                        (textContext.findRenderObject() as RenderBox)
                            .localToGlobal(
                              (textContext.findRenderObject() as RenderBox)
                                  .paintBounds
                                  .center,
                            ))
                    .distance;
            if (dist < 50) {
              item.animatedScale = 0.45;
            } else if (dist < 120) {
              item.animatedScale = 0.7;
            } else {
              item.animatedScale = 1.0;
            }
          });
        },
        onScaleEnd: (_) {
          setState(() => _showDeleteZone = false);
          if (item.isInDeleteZone) {
            setState(() => item.animatedScale = 0.0);
            Future.delayed(const Duration(milliseconds: 150), () {
              if (mounted) setState(() => textItems.remove(item));
            });
          } else {
            setState(() => item.animatedScale = 1.0);
          }
        },
        onTap: () => setState(() => item.isEditing = true),
        child: AnimatedScale(
          scale: item.animatedScale,
          duration: const Duration(milliseconds: 150),
          child: item.isEditing
              ? SizedBox(
                  width: 200,
                  child: TextField(
                    autofocus: true,
                    controller: TextEditingController(text: item.text),
                    onChanged: (value) => item.text = value,
                    onSubmitted: (_) => setState(() => item.isEditing = false),
                    style: TextStyle(
                      color: item.color,
                      fontSize: item.fontSize,
                      fontFamily: item.fontFamily,
                    ),
                    decoration: const InputDecoration(border: InputBorder.none),
                  ),
                )
              : Text(
                  item.text,
                  style: TextStyle(
                    color: item.color,
                    fontSize: item.fontSize,
                    fontFamily: item.fontFamily,
                  ),
                ),
        ),
      ),
    );
  }

  /// Builds a single draggable and scalable sticker item.
  Widget _buildStickerItem(BuildContext stickerContext, StickerItem s) {
    return Positioned(
      left: s.position.dx,
      top: s.position.dy,
      child: GestureDetector(
        onScaleStart: (details) {
          setState(() {
            _showDeleteZone = true;
            s.startScale = s.scale;
            s.startRotation = s.rotation;
            s.startFocalPoint = details.focalPoint;
            s.startPosition = s.position;
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => _calculateDeleteArea(),
            );
          });
        },
        onScaleUpdate: (details) {
          setState(() {
            s.position =
                s.startPosition + (details.focalPoint - s.startFocalPoint);
            s.scale = (s.startScale * details.scale).clamp(0.2, 5.0);
            s.rotation = s.startRotation + details.rotation;
            s.isInDeleteZone = _handleScaleUpdate(stickerContext);
            s.animatedScale = s.isInDeleteZone ? 0.6 : 1.0;
          });
        },
        onScaleEnd: (_) {
          setState(() => _showDeleteZone = false);
          if (s.isInDeleteZone) {
            setState(() => s.animatedScale = 0.0);
            Future.delayed(const Duration(milliseconds: 150), () {
              if (mounted) setState(() => stickers.remove(s));
            });
          } else {
            setState(() {
              s.isInDeleteZone = false;
              s.animatedScale = 1.0;
            });
          }
        },
        child: AnimatedScale(
          scale: s.animatedScale,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..rotateZ(s.rotation)
              ..scale(s.scale),
            child: Opacity(
              opacity: s.isInDeleteZone ? 0.7 : 1.0,
              child: Image.asset(s.path, width: 150),
            ),
          ),
        ),
      ),
    );
  }

  /// The circular delete zone that appears during scaling.
  Widget _buildDeleteZone() {
    return Positioned(
      bottom: 10,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          key: _deleteButtonKey,
          width: _deleteSize,
          height: _deleteSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.red, width: 4),
          ),
          child: const Icon(Icons.delete, color: Colors.red, size: 40),
        ),
      ),
    );
  }

  /// The bottom editor panel that switches between different tools.
  Widget _buildBottomEditor() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: switch (selectedTab) {
        EditorTab.grid => EditorGridPanel(
          key: const ValueKey('grid'),
          selectedGrid: selectedGrid,
          onGridSelected: (item) => setState(() => selectedGrid = item),
        ),
        EditorTab.color => EditorColorPanel(
          key: const ValueKey('color'),
          selectedColor: borderColor,
          onColorSelected: (color) {
            setState(() {
              final newColor = color ?? Colors.grey;
              borderColor = newColor;
              if (selectedGrid.kind == GridKind.shape &&
                  selectedGrid.slots == 1) {
                backgroundColor = color ?? Colors.white;
              }
            });
          },
        ),
        EditorTab.text => EditorTextPanel(
          key: const ValueKey('text'),
          onAddText: _addNewText,
          onTextColor: (color) => setState(() => selectedText?.color = color),
          initialFontSize: selectedText?.fontSize ?? 22,
          onFontSizeChanged: (size) =>
              setState(() => selectedText?.fontSize = size),
          onFontChanged: (font) =>
              setState(() => selectedText?.fontFamily = font),
          onStickerSelected: _addSticker,
        ),
        EditorTab.border => EditorBorderPanel(
          key: const ValueKey('border'),
          borderWidth: borderWidth,
          onChanged: (v) => setState(() => borderWidth = v),
        ),
        EditorTab.ratio => EditorRatioPanel(
          key: const ValueKey('ratio'),
          selectedRatio: selectedRatio,
          onRatioSelected: (r) => setState(() => selectedRatio = r),
        ),
        _ => const SizedBox.shrink(),
      },
    );
  }

  /// Builds the clipped shape image with interactive controls.
  Widget _buildShapeImage({
    required String shape,
    required double borderWidth,
    File? shapeImage,
  }) {
    return Center(
      child: LayoutBuilder(
        builder: (context, constraints) {
          const double shapePadding = 20;

          final imageSize = Size(
            constraints.maxWidth - (borderWidth * 2) - (shapePadding * 2),
            constraints.maxHeight - (borderWidth * 2) - (shapePadding * 2),
          );

          return SizedBox(
            width: imageSize.width,
            height: imageSize.height,

            child: ClipPath(
              clipper: ShapeImageClipper(shape),

              child: shapeImage == null
                  ? GestureDetector(
                      onTap: _pickShapeImage,
                      onDoubleTap: _pickShapeImage,
                      child: Container(
                        color: Colors.grey.shade200,
                        child: const Center(
                          child: Icon(
                            Icons.add_photo_alternate_rounded,
                            size: 36,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    )
                  : GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onDoubleTap: _pickShapeImage, // ⭐ ALWAYS WORKS

                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: InteractiveViewer(
                              transformationController: _shapeController,
                              minScale: 1.0,
                              maxScale: 5.0,
                              boundaryMargin: const EdgeInsets.all(
                                double.infinity,
                              ),
                              clipBehavior: Clip.none,

                              child: Center(
                                child: Transform.rotate(
                                  angle: shapeRotation,

                                  child: SizedBox(
                                    width: imageSize.width * 3, // ⭐ big canvas
                                    height: imageSize.height * 3,

                                    child: FittedBox(
                                      fit: BoxFit
                                          .cover, // ⭐ full image + box fill
                                      child: Image.file(shapeImage),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // 🔁 Rotate Button (optional)
                          Positioned(
                            bottom: 8,
                            right: 8,
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  shapeRotation += pi / 2;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.5),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.rotate_right,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}

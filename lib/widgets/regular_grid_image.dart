import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class RegularGridImage extends StatefulWidget {
  final int rows;
  final int columns;
  final bool showControls;
  final ValueChanged<int> onImageCountChanged;

  const RegularGridImage({
    super.key,
    required this.rows,
    required this.columns,
    this.showControls = true,
    required this.onImageCountChanged,
  });

  @override
  State<RegularGridImage> createState() => _RegularGridImageState();
}

class _RegularGridImageState extends State<RegularGridImage> {
  late List<File?> images;
  late List<TransformationController> controllers;
  late List<double> rotationAngles;

  final ImagePicker _picker = ImagePicker();
  bool _isPicking = false;

  @override
  void initState() {
    super.initState();
    final total = widget.rows * widget.columns;
    images = List.generate(total, (_) => null);
    controllers = List.generate(total, (_) => TransformationController());
    rotationAngles = List.generate(total, (_) => 0.0);
  }

  Future<void> pickImage(int index) async {
    if (_isPicking) return;
    _isPicking = true;

    try {
      final picked = await _picker.pickImage(source: ImageSource.gallery);

      if (picked != null && mounted) {
        setState(() {
          images[index] = File(picked.path);
          controllers[index].value = Matrix4.identity();
          rotationAngles[index] = 0.0;
        });

        // 🔥 notify parent with image count
        final count = images.where((img) => img != null).length;
        widget.onImageCountChanged(count);
      }
    } catch (e) {
      debugPrint("Image pick error: $e");
    } finally {
      _isPicking = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cellWidth = constraints.maxWidth / widget.columns;
        final cellHeight = constraints.maxHeight / widget.rows;

        return GridView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: images.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: widget.columns,
            childAspectRatio: cellWidth / cellHeight,
          ),
          itemBuilder: (_, index) {
            final image = images[index];

            return InkWell(
              onTap: image == null ? () => pickImage(index) : null,
              onDoubleTap: () => pickImage(index),
              child: ClipRect(
                child: image == null
                    ? const _AddImagePlaceholder()
                    : LayoutBuilder(
                  builder: (context, constraints) {
                    final boxW = constraints.maxWidth;
                    final boxH = constraints.maxHeight;

                    // ⭐ Big canvas (3x bigger)
                    final bigW = boxW * 3;
                    final bigH = boxH * 3;

                    return Stack(
                      children: [
                        Positioned.fill(
                          child: InteractiveViewer(
                            transformationController: controllers[index],
                            minScale: 1.0,   // ⭐ Prevent shrink
                            maxScale: 5.0,
                            boundaryMargin: const EdgeInsets.all(double.infinity),
                            clipBehavior: Clip.none,

                            child: Center(
                              child: Transform.rotate(
                                angle: rotationAngles[index],

                                child: SizedBox(
                                  width: bigW,
                                  height: bigH,
                                  child: FittedBox(
                                    fit: BoxFit.cover,   // ⭐ FILL THE BOX (NO empty area)
                                    child: Image.file(image),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // rotation button
                        if (widget.showControls)
                          Positioned(
                            bottom: 15,
                            right: 15,
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  rotationAngles[index] +=
                                      90 * (3.1415926535 / 180);
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.5),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.rotate_right,
                                    size: 18, color: Colors.white),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              )

            );
          },
        );
      },
    );
  }
}

class _AddImagePlaceholder extends StatelessWidget {
  const _AddImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Icon(
        Icons.add_photo_alternate_rounded,
        size: 36,
        color: Colors.blue,
      ),
    );
  }
}

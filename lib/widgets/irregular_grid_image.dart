import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../Models/slotrect_model.dart';

class IrregularGridImage extends StatefulWidget {
  final List<SlotRect> rects;
  final bool showControls;
  final ValueChanged<int> onImageCountChanged;

  const IrregularGridImage({
    super.key,
    required this.rects,
    required this.showControls,
    required this.onImageCountChanged,
  });

  @override
  State<IrregularGridImage> createState() => _IrregularGridImageState();
}

class _IrregularGridImageState extends State<IrregularGridImage> {
  final ImagePicker _picker = ImagePicker();

  final Map<int, File?> images = {};
  final Map<int, TransformationController> controllers = {};
  final Map<int, double> rotationAngles = {};

  bool _isPicking = false;

  Future<void> pickImage(int index) async {
    if (_isPicking) return;
    _isPicking = true;

    try {
      final picked = await _picker.pickImage(source: ImageSource.gallery);
      if (picked == null) return;

      setState(() {
        images[index] = File(picked.path);
        controllers[index] = TransformationController()
          ..value = Matrix4.identity();
        rotationAngles[index] = 0.0;
      });

      widget.onImageCountChanged(images.length);
    } finally {
      _isPicking = false;
    }
  }

  Widget _buildCell(int index) {
    final image = images[index];

    return ClipRect(
      child: image == null
          ? const Center(
        child: Icon(
          Icons.add_photo_alternate_rounded,
          size: 36,
          color: Colors.blue,
        ),
      )
          : LayoutBuilder(
        builder: (context, constraints) {
          final boxW = constraints.maxWidth;
          final boxH = constraints.maxHeight;

          // ⭐ Large canvas 3x bigger
          final bigW = boxW * 3;
          final bigH = boxH * 3;

          return Stack(
            children: [
              Positioned.fill(
                child: InteractiveViewer(
                  transformationController: controllers[index],
                  minScale: 1.0,   // ⭐ box fill required
                  maxScale: 5.0,
                  boundaryMargin: const EdgeInsets.all(double.infinity),
                  clipBehavior: Clip.none,

                  child: Center(
                    child: Transform.rotate(
                      angle: rotationAngles[index] ?? 0,

                      child: SizedBox(
                        width: bigW,
                        height: bigH,

                        child: FittedBox(
                          fit: BoxFit.cover, // ⭐ box fill + full image
                          child: Image.file(image),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // 🔁 Rotate Button
              if (widget.showControls)
                Positioned(
                  bottom: 15,
                  right: 15,
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        rotationAngles[index] =
                            (rotationAngles[index] ?? 0) + pi / 2;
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
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final size = constraints.biggest;

        return Stack(
          children: [
            for (int i = 0; i < widget.rects.length; i++)
              Positioned(
                left: widget.rects[i].x * size.width,
                top: widget.rects[i].y * size.height,
                width: widget.rects[i].w * size.width,
                height: widget.rects[i].h * size.height,
                child: InkWell(
                  onTap: images[i] == null ? () => pickImage(i) : null,
                  onDoubleTap: () => pickImage(i),
                  child: Container(child: _buildCell(i)),
                ),
              ),
          ],
        );
      },
    );
  }
}

import 'dart:ui';

class StickerItem {
  String path;
  Offset position;
  double scale;
  double rotation;

  Offset startPosition = Offset.zero;
  double startScale = 1.0;
  double startRotation = 0.0;
  Offset startFocalPoint = Offset.zero;

  /// ⭐ NEW FIELDS (Required for delete animations)
  bool isInDeleteZone = false;
  double animatedScale = 1.0; // Used by AnimatedScale
  double opacity = 1.0; // Can reduce when inside delete zone

  StickerItem({
    required this.path,
    required this.position,
    this.scale = 1.0,
    this.rotation = 0.0,
  });
}

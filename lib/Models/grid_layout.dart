import 'package:grid_maker/Models/slotrect_model.dart';

class GridLayout {
  final String id;
  final List<SlotRect> rects;

  const GridLayout({
    required this.id,
    required this.rects,
  });

  int get slots => rects.length;
}

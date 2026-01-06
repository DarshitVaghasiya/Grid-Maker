import 'grid_layout.dart';

enum GridKind { regular, shape }

class GridItem {
  final GridKind kind;

  // 🔹 Normal grid
  final int? rows;
  final int? columns;

  // 🔹 Irregular grid
  final GridLayout? layout;

  // 🔹 Shape grid
  final String? shape;

  final int slots;

  /// =====================
  /// NORMAL REGULAR GRID
  /// =====================
  GridItem.regular(this.rows, this.columns)
      : kind = GridKind.regular,
        layout = null,
        shape = null,
        slots = rows! * columns!;

  /// =====================
  /// IRREGULAR REGULAR GRID
  /// =====================
  GridItem.regularLayout(this.layout)
      : kind = GridKind.regular,
        rows = null,
        columns = null,
        shape = null,
        slots = layout!.slots;

  /// =====================
  /// SHAPE GRID
  /// =====================
  GridItem.shape(
      this.rows,
      this.columns, {
        required this.shape,
        required this.slots,
      })  : kind = GridKind.shape,
        layout = null;
}

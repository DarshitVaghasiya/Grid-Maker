enum GridKind { regular, shape }

class GridItem {
  final GridKind kind;
  final int? rows;
  final int? columns;
  final String? shape; // diamond, star, heart, hex

  GridItem.regular(this.rows, this.columns)
      : kind = GridKind.regular,
        shape = null;

  GridItem.shape(this.shape)
      : kind = GridKind.shape,
        rows = null,
        columns = null;
}
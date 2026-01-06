import 'package:grid_maker/Models/grid_layout.dart';
import 'package:grid_maker/Models/grid_type.dart';
import 'package:grid_maker/Models/slotrect_model.dart';

final List<List<GridItem>> gridPages = [
  /// =========================
  /// PAGE 1 – REGULAR GRIDS
  /// =========================
  [
    /// 🔹 Normal equal grids
    GridItem.regular(1, 1),
    GridItem.regular(1, 2),
    GridItem.regular(2, 1),
    GridItem.regular(1, 3),
    GridItem.regular(2, 2),
    GridItem.regular(2, 3),
    GridItem.regular(3, 2),
    GridItem.regular(3, 3),
    GridItem.regular(4, 2),

    /// 🔹 3 images – irregular (from your images)
    GridItem.regularLayout(
      GridLayout(
        id: "3_left_big",
        rects: const [
          SlotRect(0, 0, 0.6, 1),
          SlotRect(0.6, 0, 0.4, 0.5),
          SlotRect(0.6, 0.5, 0.4, 0.5),
        ],
      ),
    ),

    GridItem.regularLayout(
      GridLayout(
        id: "3_top_big",
        rects: const [
          SlotRect(0, 0, 1, 0.6),
          SlotRect(0, 0.6, 0.5, 0.4),
          SlotRect(0.5, 0.6, 0.5, 0.4),
        ],
      ),
    ),

    GridItem.regularLayout(
      GridLayout(
        id: "3_right_big",
        rects: const [
          SlotRect(0.4, 0, 0.6, 1),
          SlotRect(0, 0, 0.4, 0.5),
          SlotRect(0, 0.5, 0.4, 0.5),
        ],
      ),
    ),

    /// 🔹 4 images – irregular
    GridItem.regularLayout(
      GridLayout(
        id: "4_horizontal_big",
        rects: const [
          SlotRect(0, 0, 1, 0.5),
          SlotRect(0, 0.5, 0.33, 0.5),
          SlotRect(0.33, 0.5, 0.33, 0.5),
          SlotRect(0.66, 0.5, 0.34, 0.5),
        ],
      ),
    ),

    GridItem.regularLayout(
      GridLayout(
        id: "4_vertical_big",
        rects: const [
          SlotRect(0, 0, 0.5, 1),
          SlotRect(0.5, 0, 0.5, 0.33),
          SlotRect(0.5, 0.33, 0.5, 0.33),
          SlotRect(0.5, 0.66, 0.5, 0.34),
        ],
      ),
    ),

    /// 🔹 5 images – center big
    GridItem.regularLayout(
      GridLayout(
        id: "5_center_big",
        rects: const [
          SlotRect(0.25, 0.25, 0.5, 0.5),
          SlotRect(0, 0, 0.5, 0.25),
          SlotRect(0.5, 0, 0.5, 0.25),
          SlotRect(0, 0.75, 0.5, 0.25),
          SlotRect(0.5, 0.75, 0.5, 0.25),
        ],
      ),
    ),
  ],

  /// =========================
  /// PAGE 2 – SHAPE GRIDS
  /// =========================
  [
    GridItem.shape(1, 1, shape: "circle", slots: 1),
    GridItem.shape(2, 1, shape: "circle2", slots: 3),
    GridItem.shape(1, 2, shape: "circle3", slots: 3),
    GridItem.shape(2, 2, shape: "circle4", slots: 5),

    GridItem.shape(1, 1, shape: "diamond", slots: 1),
    GridItem.shape(2, 1, shape: "diamond2", slots: 3),
    GridItem.shape(1, 2, shape: "diamond3", slots: 3),
    GridItem.shape(2, 2, shape: "diamond4", slots: 5),

    GridItem.shape(1, 1, shape: "hex", slots: 1),
    GridItem.shape(2, 1, shape: "hex2", slots: 3),
    GridItem.shape(1, 2, shape: "hex3", slots: 3),
    GridItem.shape(2, 2, shape: "hex4", slots: 5),

    GridItem.shape(1, 1, shape: "heart", slots: 1),
    GridItem.shape(2, 1, shape: "heart2", slots: 3),
    GridItem.shape(1, 2, shape: "heart3", slots: 3),
    GridItem.shape(2, 2, shape: "heart4", slots: 5),

    GridItem.shape(1, 1, shape: "star", slots: 1),
    GridItem.shape(2, 1, shape: "star2", slots: 3),
    GridItem.shape(1, 2, shape: "star3", slots: 3),
    GridItem.shape(2, 2, shape: "star4", slots: 5),
  ],
];

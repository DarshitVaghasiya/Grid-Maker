import 'package:grid_maker/Models/grid_type.dart';

final List<List<GridItem>> gridPages = [
  /// PAGE 1 – REGULAR GRIDS
  [
    GridItem.regular(1, 1),
    GridItem.regular(1, 2),
    GridItem.regular(2, 1),
    GridItem.regular(1, 3),
    GridItem.regular(2, 2),
    GridItem.regular(2, 3),
    GridItem.regular(3, 2),
    GridItem.regular(3, 3),
    GridItem.regular(4, 2),
  ],

  /// PAGE 2 – SHAPE GRIDS
  [
    GridItem.shape("circle"),
    GridItem.shape("circle2"),
    GridItem.shape("circle3"),
    GridItem.shape("circle4"),
    GridItem.shape("diamond"),
    GridItem.shape("diamond2"),
    GridItem.shape("diamond3"),
    GridItem.shape("diamond4"),
    GridItem.shape("hex"),
    GridItem.shape("hex2"),
    GridItem.shape("hex3"),
    GridItem.shape("hex4"),
    GridItem.shape("heart"),
    GridItem.shape("heart2"),
    GridItem.shape("heart3"),
    GridItem.shape("heart4"),
    GridItem.shape("star"),
    GridItem.shape("star2"),
    GridItem.shape("star3"),
    GridItem.shape("star4"),
  ]
];

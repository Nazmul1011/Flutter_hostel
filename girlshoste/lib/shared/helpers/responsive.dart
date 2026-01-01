import 'package:flutter/widgets.dart';

class R {
  static late double w; // width ratio
  static late double h; // height ratio
  static late double sp; // text scale ratio

  static void init(BuildContext context) {
    final size = MediaQuery.of(context).size;

    w = size.width / 390;   // base width (iPhone 13 / modern baseline)
    h = size.height / 844;  // base height
    sp = w;                 // keep fonts consistent
  }

  // FONT
  static double font(double s) => s * sp;

  // SPACING
  static double space(double s) => s * h;
  static double width(double s) => s * w;
  static double height(double s) => s * h;

  // RADIUS (NEW)
  static double radius(double r) {
    // radius should usually scale with width for consistency
    return r * w;
  }
}

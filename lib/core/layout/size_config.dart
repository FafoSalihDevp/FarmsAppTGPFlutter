import 'package:flutter/widgets.dart';

class SizeConfig {
  static double? screenWidth;
  static double? screenHeight;
  static double? defaultSize;
  static Orientation? orientation;

  static void init(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    orientation = MediaQuery.of(context).orientation;

    defaultSize = orientation == Orientation.landscape
        // ? screenHeight! * .024
        // : screenWidth! * .024;
        ? screenHeight! * 0.015
        : screenWidth! * 0.024;
    print('this is the default size $defaultSize');
  }
}

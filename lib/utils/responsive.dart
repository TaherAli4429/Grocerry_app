import 'package:flutter/widgets.dart';

class Responsive {
  static late double screenWidth;
  static late double screenHeight;

  static void init(BuildContext context) {
    final size = MediaQuery.of(context).size;
    screenWidth = size.width;
    screenHeight = size.height;
  }

  static double width(double percentage) => screenWidth * (percentage / 100);
  static double height(double percentage) => screenHeight * (percentage / 100);
  static double fontSize(double percentage) => screenWidth * (percentage / 100);
}

extension ResponsiveExtension on num {
  double get w => Responsive.width(toDouble());
  double get h => Responsive.height(toDouble());
  double get sp => Responsive.fontSize(toDouble());
}

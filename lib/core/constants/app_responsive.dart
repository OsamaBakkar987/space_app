import 'package:flutter/material.dart';

class AppResponsive {
  static late double _width;
  static late double _height;

  static void init(BuildContext context) {
    _width = MediaQuery.of(context).size.width;
    _height = MediaQuery.of(context).size.height;
  }

  static double w(double percent) => _width * (percent / 100);

  static double h(double percent) => _height * (percent / 100);

  static double sp(double size) => _width * (size / 375);

  static double r(double size) => _width * (size / 375);

  static bool get isTablet => _width >= 600;

  static bool get isMobile => _width < 600;
}

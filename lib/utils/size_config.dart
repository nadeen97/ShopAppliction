import 'package:flutter/material.dart';

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static const double designWidth = 375.0;
  static const double designHeight = 929.0;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
  }

  static double getScalableWidth(double inputWidth) {
    return (screenWidth / designWidth) * inputWidth;
  }

  static double getScalableHeight(double inputHeight) {
    return (screenHeight / designHeight) * inputHeight;
  }

  static double getScalableFontSize() {
    return screenWidth / designWidth;
  }
}

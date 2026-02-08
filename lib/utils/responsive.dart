import 'package:flutter/material.dart';

class Responsive {
  // Breakpoints
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
      MediaQuery.of(context).size.width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1024;

  // Screen dimensions
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  // Raw text scale factor (from system settings)
  static double textScaleFactor(BuildContext context) =>
      MediaQuery.of(context).textScaleFactor;

  // Clamped text scale factor (recommended)
  static double clampedTextScaleFactor(
    BuildContext context, {
    double min = 1.0,
    double max = 1.2,
  }) {
    final scale = MediaQuery.of(context).textScaleFactor;
    return scale.clamp(min, max);
  }

  // Scaled font size helper
  static double scaledText(
    BuildContext context,
    double fontSize, {
    double minScale = 1.0,
    double maxScale = 1.2,
  }) {
    return fontSize *
        clampedTextScaleFactor(
          context,
          min: minScale,
          max: maxScale,
        );
  }
}

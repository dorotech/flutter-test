import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Responsivity {
  static bool isMobile(BuildContext context) {
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  static bool isDesktop(BuildContext context) {
    return defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux;
  }

  static int getCrossAxisCount(BuildContext context) {
    if (isDesktop(context)) {
      return 4;
    } else {
      return 2;
    }
  }

  static double getChildAspectRatio(BuildContext context) {
    if (isDesktop(context)) {
      return 0.8;
    } else {
      return 0.7;
    }
  }

  static EdgeInsets getPadding(BuildContext context) {
    if (isDesktop(context)) {
      return const EdgeInsets.symmetric(horizontal: 40, vertical: 24);
    } else {
      return const EdgeInsets.all(8.0);
    }
  }
}
import 'dart:math' as math;

import 'package:flutter/material.dart';

class AppResponsive {
  static double pagePadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < 360) return 16;
    if (width < 430) return 20;
    return 24;
  }

  static double scale(BuildContext context, double value) {
    final width = MediaQuery.sizeOf(context).width;
    final factor = (width / 390).clamp(0.88, 1.14);
    return value * factor;
  }

  static bool isCompactHeight(BuildContext context) {
    return MediaQuery.sizeOf(context).height < 760;
  }

  static double maxContentWidth(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return math.min(width, 520);
  }

  const AppResponsive._();
}

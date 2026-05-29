import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppShadows {

  static List<BoxShadow> neonGreen = [
    BoxShadow(
      color: AppColors.neonGreen.withOpacity(0.5),
      blurRadius: 20,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> neonRed = [
    BoxShadow(
      color: AppColors.neonRed.withOpacity(0.5),
      blurRadius: 20,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> neonBlue = [
    BoxShadow(
      color: AppColors.neonBlue.withOpacity(0.5),
      blurRadius: 20,
      spreadRadius: 1,
    ),
  ];
}
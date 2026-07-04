import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_responsive.dart';

class AppTextStyles {
  static TextStyle pageTitle = TextStyle(
    fontSize: AppResponsive.sp(48),
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static TextStyle titleLarge = TextStyle(
    fontSize: AppResponsive.sp(24),
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static TextStyle bodyLarge = TextStyle(
    fontSize: AppResponsive.sp(16),
    fontWeight: FontWeight.normal,
    color: AppColors.white,
  );

  static TextStyle buttonText = TextStyle(
    fontSize: AppResponsive.sp(20),
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );
}

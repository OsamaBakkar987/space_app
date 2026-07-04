import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_responsive.dart';

class NavArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const NavArrowButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    AppResponsive.init(context);

    return SizedBox(
      width: AppResponsive.w(12),
      height: AppResponsive.w(12),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: onPressed == null
              ? AppColors.white.withValues(alpha: 0.15)
              : AppColors.red,
          foregroundColor: AppColors.white,
          shape: const CircleBorder(),
        ),
        child: Icon(icon, size: AppResponsive.sp(24)),
      ),
    );
  }
}

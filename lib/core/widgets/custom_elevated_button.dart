import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_responsive.dart';
import '../constants/app_text_styles.dart';

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;

  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    AppResponsive.init(context);

    return SizedBox(
      width: double.infinity,
      height: AppResponsive.h(7),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppResponsive.r(28)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: AppTextStyles.buttonText,
            ),
            if (icon != null) ...[
              SizedBox(width: AppResponsive.w(2)),
              Icon(
                icon,
                size: AppResponsive.sp(24),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

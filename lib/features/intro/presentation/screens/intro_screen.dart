import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_responsive.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/custom_elevated_button.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppResponsive.init(context);

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset('assets/images/earth.png', fit: BoxFit.cover),
            ),
            Positioned.fill(
              child: Container(color: AppColors.black.withValues(alpha: 0.45)),
            ),
            Padding(
              padding: EdgeInsets.all(AppResponsive.w(5)),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: Text(
                        AppStrings.universeTitle,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.pageTitle,
                      ),
                    ),
                  ),
                  CustomElevatedButton(
                    text: AppStrings.explore,
                    icon: Icons.arrow_forward,
                    onPressed: () {
                      Navigator.pushNamed(context, '/explore');
                    },
                  ),
                  SizedBox(height: AppResponsive.h(2)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

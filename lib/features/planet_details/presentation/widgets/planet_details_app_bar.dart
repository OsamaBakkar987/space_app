import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_responsive.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/models/planet_model.dart';

class PlanetDetailsAppBar extends StatelessWidget {
  final PlanetModel currentPlanet;

  const PlanetDetailsAppBar({super.key, required this.currentPlanet});

  @override
  Widget build(BuildContext context) {
    AppResponsive.init(context);

    return SizedBox(
      height: AppResponsive.h(32),
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(currentPlanet.image, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.black.withValues(alpha: 0.15),
                    AppColors.black.withValues(alpha: 0.95),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppResponsive.w(5)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // زرار الرجوع
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: AppColors.white,
                    size: AppResponsive.sp(28),
                  ),
                ),
                const Spacer(),
                Text(currentPlanet.name, style: AppTextStyles.pageTitle),
                SizedBox(height: AppResponsive.h(1)),
                Text(currentPlanet.title, style: AppTextStyles.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

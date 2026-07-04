import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_responsive.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/models/planet_model.dart';
import '../widgets/planet_details_app_bar.dart';

class PlanetDetailsScreen extends StatelessWidget {
  final PlanetModel currentPlanet;

  const PlanetDetailsScreen({
    super.key,
    required this.currentPlanet,
  });

  @override
  Widget build(BuildContext context) {
    AppResponsive.init(context);

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PlanetDetailsAppBar(currentPlanet: currentPlanet),
              Padding(
                padding: EdgeInsets.all(AppResponsive.w(5)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.about,
                      style: AppTextStyles.titleLarge,
                    ),
                    SizedBox(height: AppResponsive.h(2)),
                    Text(
                      currentPlanet.about,
                      style: AppTextStyles.bodyLarge,
                    ),
                    SizedBox(height: AppResponsive.h(4)),
                    buildPlanetInfo(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPlanetInfo() {
    return Column(
      children: [
        // بيانات الكوكب
        buildFactRow(AppStrings.distanceFromSun, currentPlanet.distanceFromSun),
        buildFactRow(AppStrings.lengthOfDay, currentPlanet.lengthOfDay),
        buildFactRow(AppStrings.orbitalPeriod, currentPlanet.orbitalPeriod),
        buildFactRow(AppStrings.radius, currentPlanet.radius),
        buildFactRow(AppStrings.mass, currentPlanet.mass),
        buildFactRow(AppStrings.gravity, currentPlanet.gravity),
        buildFactRow(AppStrings.surfaceArea, currentPlanet.surfaceArea),
      ],
    );
  }

  Widget buildFactRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppResponsive.h(2)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.bodyLarge,
            ),
          ),
          SizedBox(width: AppResponsive.w(4)),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTextStyles.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}

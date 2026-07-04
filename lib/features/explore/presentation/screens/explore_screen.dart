import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_responsive.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/models/planet_model.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../widgets/nav_arrow_button.dart';
import '../widgets/planet_app_bar.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final PageController pageController = PageController();
  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppResponsive.init(context);

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: planetList.isEmpty
            ? Center(
                child: Text(
                  AppStrings.explore,
                  style: AppTextStyles.pageTitle,
                ),
              )
            : buildPlanetInfo(context),
      ),
    );
  }

  Widget buildPlanetInfo(BuildContext context) {
    final PlanetModel currentPlanet = planetList[currentIndex];

    return Column(
      children: [
        buildAppBar(currentPlanet),
        Expanded(
          // page view للكواكب
          child: PageView.builder(
            controller: pageController,
            itemCount: planetList.length,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final PlanetModel imgPlanet = planetList[index];

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    imgPlanet.image,
                    width: AppResponsive.w(75),
                    height: AppResponsive.h(32),
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: AppResponsive.h(3)),
                  Text(
                    imgPlanet.name,
                    style: AppTextStyles.pageTitle,
                  ),
                ],
              );
            },
          ),
        ),
        buildBottomButtons(currentPlanet),
        Padding(
          padding: EdgeInsets.all(AppResponsive.w(5)),
          child: CustomElevatedButton(
            text: '${AppStrings.explore} ${currentPlanet.name}',
            icon: Icons.arrow_forward,
            onPressed: () {
              Navigator.pushNamed(
                context,
                '/details',
                arguments: currentPlanet,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget buildAppBar(PlanetModel currentPlanet) {
    return PlanetAppBar(currentPlanet: currentPlanet);
  }

  Widget buildBottomButtons(PlanetModel currentPlanet) {
    final bool isFirstPlanet = currentIndex == 0;
    final bool isLastPlanet = currentIndex == planetList.length - 1;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppResponsive.w(5)),
      child: Row(
        children: [
          NavArrowButton(
            icon: Icons.arrow_back,
            onPressed: isFirstPlanet
                ? null
                : () {
                    pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
          ),
          Expanded(
            child: Center(
              child: Text(
                currentPlanet.name,
                style: AppTextStyles.titleLarge,
              ),
            ),
          ),
          NavArrowButton(
            icon: Icons.arrow_forward,
            onPressed: isLastPlanet
                ? null
                : () {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
          ),
        ],
      ),
    );
  }
}

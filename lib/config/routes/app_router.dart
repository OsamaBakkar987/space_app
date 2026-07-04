import 'package:flutter/material.dart';

import '../../core/models/planet_model.dart';
import '../../features/explore/presentation/screens/explore_screen.dart';
import '../../features/intro/presentation/screens/intro_screen.dart';
import '../../features/planet_details/presentation/screens/planet_details_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (context) => const IntroScreen(),
        );
      case '/explore':
        return MaterialPageRoute(
          builder: (context) => const ExploreScreen(),
        );
      case '/details':
        final PlanetModel currentPlanet = settings.arguments as PlanetModel;

        return MaterialPageRoute(
          builder: (context) => PlanetDetailsScreen(
            currentPlanet: currentPlanet,
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => const IntroScreen(),
        );
    }
  }
}

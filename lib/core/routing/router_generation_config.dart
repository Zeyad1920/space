
import 'package:go_router/go_router.dart';
import 'package:space_assim/core/routing/app_routes.dart';
import 'package:space_assim/feature/explore/models/univers_model.dart';
import 'package:space_assim/feature/explore/screen/explore_universe_screen.dart';
import 'package:space_assim/feature/explore/screen/universe_details_screen.dart';
import 'package:space_assim/feature/onboarding/screen/onboarding_screen.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.onBoardingScreen,
    routes: [
      GoRoute(
        path: AppRoutes.onBoardingScreen,
        builder: (context, state) => OnboardingScreen(),
        name: 'onBoardingScreen',
      ),
      GoRoute(
        path: AppRoutes.exploreScreen,
        builder: (context, state) => ExploreScreen(),
        name: 'exploreScreen',
      ),
      
 
      GoRoute(
        path: AppRoutes.universeDetailsScreen,
        builder: (context, state) =>
      UniverseDetailsScreen(planet: state.extra as Planet),

        name: 'universeDetailsScreen',
      ),
      
 
  
     
      
    ],
  );
}
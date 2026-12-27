import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cambodia_travel_ai_mobile/features/ai_chat/ai_chat_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/forgot_password_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/login_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/onboarding_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/providers/auth_provider.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/register_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/authentication/splash_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/destinations/destinations_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/discover/discover_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/favorites/favorites_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/home/home_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/hotels/hotels_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/map/map_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/profile/edit_profile_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/profile/profile_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/profile/settings_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/restaurants/restaurants_screen.dart';
import 'package:cambodia_travel_ai_mobile/features/trip_planner/trip_planner_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String settings = '/settings';

  // Team feature routes
  static const String discover = '/discover';
  static const String destinations = '/destinations';
  static const String favorites = '/favorites';
  static const String aiChat = '/ai-chat';
  static const String tripPlanner = '/trip-planner';
  static const String map = '/map';
  static const String hotels = '/hotels';
  static const String restaurants = '/restaurants';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (BuildContext context, GoRouterState state) {
      final authState = ref.read(authProvider);
      final location = state.matchedLocation;

      // Protect edit-profile for authenticated users only
      if (location == AppRoutes.editProfile && !authState.isAuthenticated) {
        return AppRoutes.login;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.editProfile,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.discover,
        builder: (context, state) => const DiscoverScreen(),
      ),
      GoRoute(
        path: AppRoutes.destinations,
        builder: (context, state) => const DestinationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: AppRoutes.aiChat,
        builder: (context, state) => const AiChatScreen(),
      ),
      GoRoute(
        path: AppRoutes.tripPlanner,
        builder: (context, state) => const TripPlannerScreen(),
      ),
      GoRoute(
        path: AppRoutes.map,
        builder: (context, state) => const MapScreen(),
      ),
      GoRoute(
        path: AppRoutes.hotels,
        builder: (context, state) => const HotelsScreen(),
      ),
      GoRoute(
        path: AppRoutes.restaurants,
        builder: (context, state) => const RestaurantsScreen(),
      ),
    ],
  );
});

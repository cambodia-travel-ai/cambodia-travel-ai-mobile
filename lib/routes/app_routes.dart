import 'package:flutter/material.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String discover = '/discover';
  static const String destinations = '/destinations';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String aiChat = '/ai-chat';
  static const String tripPlanner = '/trip-planner';
  static const String map = '/map';
  static const String hotels = '/hotels';
  static const String restaurants = '/restaurants';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) =>
          Scaffold(body: Center(child: Text('Route: ${settings.name}'))),
    );
  }
}

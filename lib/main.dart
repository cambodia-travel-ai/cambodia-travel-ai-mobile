import 'package:cambodia_travel_ai_mobile/features/destinations/destinations_screen.dart';
import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_theme.dart';
import 'package:cambodia_travel_ai_mobile/core/localization/app_localizations.dart';
import 'package:cambodia_travel_ai_mobile/routes/app_routes.dart';

void main() {
  runApp(const CambodiaTravelApp());
}

class CambodiaTravelApp extends StatelessWidget {
  const CambodiaTravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cambodia Travel AI',
      theme: AppTheme.lightTheme,
      localizationsDelegates: const [AppLocalizations.delegate],
      supportedLocales: AppLocalizations.supportedLocales,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
      // home: DestinationsScreen(),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_theme.dart';
import 'package:cambodia_travel_ai_mobile/core/localization/app_localizations.dart';
import 'package:cambodia_travel_ai_mobile/core/routes/app_router.dart';

void main() {
  runApp(const CambodiaTravelApp());
}

class CambodiaTravelApp extends StatelessWidget {
  const CambodiaTravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Cambodia Travel AI',
      theme: AppTheme.lightTheme,
      localizationsDelegates: const [AppLocalizations.delegate],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cambodia_travel_ai_mobile/core/theme/app_colors.dart';
import 'package:cambodia_travel_ai_mobile/core/theme/app_typography.dart';

/// Plain [TextStyle] builder used to verify the type scale without triggering
/// Google Fonts loading (which requires network access or bundled assets).
TextStyle _fakeFontBuilder({
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
  double? height,
  double? letterSpacing,
}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

void main() {
  group('AppTypography', () {
    late TextTheme theme;

    setUp(() {
      theme = AppTypography.buildTextTheme(_fakeFontBuilder);
    });

    test('uses the required font sizes', () {
      expect(theme.displayLarge?.fontSize, 32);
      expect(theme.headlineLarge?.fontSize, 28);
      expect(theme.headlineMedium?.fontSize, 24);
      expect(theme.titleLarge?.fontSize, 20);
      expect(theme.titleMedium?.fontSize, 16);
      expect(theme.bodyLarge?.fontSize, 16);
      expect(theme.bodyMedium?.fontSize, 14);
      expect(theme.bodySmall?.fontSize, 12);
      expect(theme.labelLarge?.fontSize, 14);
    });

    test('uses the expected font weights', () {
      expect(theme.displayLarge?.fontWeight, FontWeight.bold);
      expect(theme.headlineLarge?.fontWeight, FontWeight.bold);
      expect(theme.headlineMedium?.fontWeight, FontWeight.w600);
      expect(theme.titleLarge?.fontWeight, FontWeight.w600);
      expect(theme.titleMedium?.fontWeight, FontWeight.w600);
      expect(theme.bodyLarge?.fontWeight, FontWeight.normal);
      expect(theme.bodyMedium?.fontWeight, FontWeight.normal);
      expect(theme.bodySmall?.fontWeight, FontWeight.normal);
      expect(theme.labelLarge?.fontWeight, FontWeight.w600);
    });

    test('reuses AppColors tokens for text colors', () {
      expect(theme.displayLarge?.color, AppColors.primaryText);
      expect(theme.bodyLarge?.color, AppColors.primaryText);
      expect(theme.bodySmall?.color, AppColors.secondary);
      expect(theme.labelLarge?.color, AppColors.primaryText);
    });
  });
}

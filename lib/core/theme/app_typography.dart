import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography system supporting English (Inter) and Khmer (Kantumruy Pro).
class AppTypography {
  AppTypography._();

  static String? fontFamily(String languageCode) {
    return languageCode == 'km'
        ? GoogleFonts.kantumruyPro().fontFamily
        : GoogleFonts.inter().fontFamily;
  }

  static TextStyle _baseStyle({
    required String languageCode,
    required double fontSize,
    required FontWeight fontWeight,
    Color color = AppColors.primaryText,
    double? height,
    double? letterSpacing,
  }) {
    final isKhmer = languageCode == 'km';
    final effectiveHeight = height ?? (isKhmer ? 1.5 : 1.35);

    if (isKhmer) {
      return GoogleFonts.kantumruyPro(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: effectiveHeight,
      );
    }

    final khmerFallback = GoogleFonts.kantumruyPro().fontFamily;
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: effectiveHeight,
      letterSpacing: letterSpacing,
    ).copyWith(
      fontFamilyFallback: khmerFallback != null ? [khmerFallback] : null,
    );
  }

  /// Display: 32px
  static TextStyle display({String languageCode = 'en', Color? color}) =>
      _baseStyle(
        languageCode: languageCode,
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.primaryText,
        height: languageCode == 'km' ? 1.45 : 1.2,
        letterSpacing: languageCode == 'km' ? null : -0.6,
      );

  /// Screen heading: 26px
  static TextStyle screenHeading({String languageCode = 'en', Color? color}) =>
      _baseStyle(
        languageCode: languageCode,
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.primaryText,
        height: languageCode == 'km' ? 1.45 : 1.25,
        letterSpacing: languageCode == 'km' ? null : -0.4,
      );

  /// Section heading: 20px
  static TextStyle sectionHeading({String languageCode = 'en', Color? color}) =>
      _baseStyle(
        languageCode: languageCode,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.primaryText,
        height: languageCode == 'km' ? 1.45 : 1.3,
        letterSpacing: languageCode == 'km' ? null : -0.2,
      );

  /// Body: 16px
  static TextStyle body({
    String languageCode = 'en',
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
  }) =>
      _baseStyle(
        languageCode: languageCode,
        fontSize: 16,
        fontWeight: fontWeight,
        color: color ?? AppColors.primaryText,
        height: languageCode == 'km' ? 1.55 : 1.45,
        letterSpacing: languageCode == 'km' ? null : -0.1,
      );

  /// Caption: 12px
  static TextStyle caption({
    String languageCode = 'en',
    FontWeight fontWeight = FontWeight.w500,
    Color? color,
  }) =>
      _baseStyle(
        languageCode: languageCode,
        fontSize: 12,
        fontWeight: fontWeight,
        color: color ?? AppColors.accessibleSecondaryText,
        height: languageCode == 'km' ? 1.5 : 1.35,
        letterSpacing: languageCode == 'km' ? null : 0.15,
      );

  static TextTheme textTheme(String languageCode) {
    final baseTheme = languageCode == 'km'
        ? GoogleFonts.kantumruyProTextTheme()
        : GoogleFonts.interTextTheme();

    return baseTheme.copyWith(
      displaySmall: display(languageCode: languageCode),
      headlineMedium: screenHeading(languageCode: languageCode),
      titleLarge: sectionHeading(languageCode: languageCode),
      titleMedium: body(
        languageCode: languageCode,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: body(languageCode: languageCode),
      bodyMedium: body(
        languageCode: languageCode,
        color: AppColors.accessibleSecondaryText,
      ),
      bodySmall: caption(languageCode: languageCode),
      labelLarge: body(
        languageCode: languageCode,
        fontWeight: FontWeight.w600,
        color: AppColors.onPrimary,
      ),
      labelSmall: caption(languageCode: languageCode),
    );
  }
}

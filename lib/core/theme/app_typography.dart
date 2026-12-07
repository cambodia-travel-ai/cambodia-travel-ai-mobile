import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Signature shared by the Google Fonts builders used by this file.
///
/// Both [GoogleFonts.inter] and [GoogleFonts.notoSansKhmer] expose the same
/// optional named parameters, so a single builder type lets us keep the
/// English and Khmer text themes perfectly in sync.
typedef AppFontBuilder = TextStyle Function({
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
  double? height,
  double? letterSpacing,
});

/// Centralized typography tokens for Cambodia Travel AI.
///
/// Provides two ready-to-use [TextTheme] configurations:
/// * [english] uses the **Inter** typeface.
/// * [khmer] uses the **Noto Sans Khmer** typeface.
///
/// Reusing these themes (instead of hardcoding `TextStyle`s inside widgets)
/// keeps text sizes, weights and colors consistent across the app.
class AppTypography {
  AppTypography._();

  /// Text theme for English content, rendered with Inter.
  static TextTheme get english => buildTextTheme(GoogleFonts.inter);

  /// Text theme for Khmer content, rendered with Noto Sans Khmer.
  static TextTheme get khmer => buildTextTheme(GoogleFonts.notoSansKhmer);

  /// Selects the correct [TextTheme] for [locale].
  ///
  /// Falls back to [english] for any non-Khmer locale.
  static TextTheme forLocale(Locale locale) {
    return locale.languageCode == 'km' ? khmer : english;
  }

  /// Builds a [TextTheme] with a consistent scale using [fontBuilder].
  ///
  /// Exposed for testing so the scale can be verified with a plain
  /// [TextStyle] builder, without triggering Google Fonts loading.
  @visibleForTesting
  static TextTheme buildTextTheme(AppFontBuilder fontBuilder) {
    return TextTheme(
      displayLarge: fontBuilder(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryText,
        height: 1.25,
      ),
      headlineLarge: fontBuilder(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryText,
        height: 1.3,
      ),
      headlineMedium: fontBuilder(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryText,
        height: 1.3,
      ),
      titleLarge: fontBuilder(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryText,
        height: 1.35,
      ),
      titleMedium: fontBuilder(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryText,
        height: 1.4,
      ),
      bodyLarge: fontBuilder(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.primaryText,
        height: 1.5,
      ),
      bodyMedium: fontBuilder(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.primaryText,
        height: 1.45,
      ),
      bodySmall: fontBuilder(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: AppColors.secondary,
        height: 1.4,
      ),
      labelLarge: fontBuilder(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryText,
        height: 1.3,
      ),
    );
  }
}

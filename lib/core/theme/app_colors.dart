import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary colors - Design spec
  static const Color primary = Color(0xFF2563EB);      // #2563EB
  static const Color secondary = Color(0xFF38BDF8);    // #38BDF8
  static const Color background = Color(0xFFF8FAFC);   // #F8FAFC
  static const Color surface = Color(0xFFFFFFFF);      // White
  static const Color error = Color(0xFFEF4444);        // Red-500
  
  // Text colors
  static const Color onPrimary = Color(0xFFFFFFFF);    // White
  static const Color onSurface = Color(0xFF1E293B);    // Slate-800
  static const Color onSurfaceVariant = Color(0xFF64748B); // Slate-500
  
  // Semantic colors
  static const Color success = Color(0xFF22C55E);      // Green-500
  static const Color warning = Color(0xFFF59E0B);      // Amber-500
  static const Color info = Color(0xFF3B82F6);         // Blue-500
  
  // Gradient colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Status colors
  static const Color online = Color(0xFF22C55E);
  static const Color offline = Color(0xFF94A3B8);
}

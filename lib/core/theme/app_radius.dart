/// Centralized corner-radius design tokens.
///
/// Keeping radii in one place avoids magic numbers and keeps the UI
/// visually consistent. Prefer these tokens over raw values.
class AppRadius {
  AppRadius._();

  /// Small radius for compact elements such as chips and tags.
  static const double sm = 8.0;

  /// Medium radius for buttons, inputs and inner media.
  static const double md = 12.0;

  /// Large radius for cards and surfaces.
  static const double lg = 16.0;

  /// Extra-large radius for prominent panels and sheets.
  static const double xl = 24.0;

  /// Fully rounded radius for pill-shaped controls.
  static const double pill = 999.0;
}

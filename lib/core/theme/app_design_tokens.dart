/// Shared spacing values from the approved 4 dp layout scale.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double display = 40;
}

/// Shared corner radii for controls, fields, cards, and sheets.
abstract final class AppRadius {
  static const double control = 8;
  static const double field = 12;
  static const double card = 16;
  static const double sheet = 24;
}

/// Subtle elevation scale; surfaces favor borders over heavy shadows.
abstract final class AppElevation {
  static const double flat = 0;
  static const double card = 1;
  static const double interactive = 2;
  static const double modal = 4;
}

import 'package:material_ui/material_ui.dart';

/// Shared spatial rhythm (multiples of 4dp) and expressive corner radii.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;

  static const double artworkRadius = 24;
  static const double cardRadius = 20;
  static const double miniPlayerRadius = 24;
  static const double sheetRadius = 32;
  static const double pillRadius = 999;

  static const Duration fastAnim = Duration(milliseconds: 180);
  static const Duration standardAnim = Duration(milliseconds: 260);
  static const Curve expressiveCurve = Curves.easeOutCubic;
}

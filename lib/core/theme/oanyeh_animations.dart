import 'package:flutter/animation.dart';

/// Shared motion durations and curves for OANYEH micro-interactions.
abstract final class OanyehAnimations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 380);
  static const Duration slow = Duration(milliseconds: 650);
  static const Duration ringEntrance = Duration(milliseconds: 900);
  static const Duration ringPulse = Duration(milliseconds: 2400);
  static const Duration cardFlip = Duration(milliseconds: 550);
  static const Duration convergenceFill = Duration(milliseconds: 1100);
  static const Duration loadingWave = Duration(milliseconds: 1200);

  static const Curve springCurve = Curves.easeOutBack;
  static const Curve gentleCurve = Curves.easeInOutCubic;
  static const Curve selectionCurve = Curves.easeOutQuart;
}

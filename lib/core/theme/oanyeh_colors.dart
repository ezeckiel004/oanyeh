import 'package:flutter/material.dart';

/// Official OANYEH visual palette tokens (Phase 0 frozen design system).
abstract final class OanyehColors {
  /// Active state, answer selection, strong interactive accents.
  static const Color rubis = Color(0xFF9B111E);

  /// Main gradient background (immersive screens), partner cards, progress bar.
  static const Color bordeaux = Color(0xFF800020);

  /// Deep dark background, dark card borders, primary text on cream surfaces.
  static const Color nuit = Color(0xFF3B0A14);

  /// Reading/journey screen background, user cards, inverted primary buttons.
  static const Color creme = Color(0xFFF7EEE6);

  /// Right intertwined ring, convergence ring, uppercase micro-titles, halos.
  static const Color orDoux = Color(0xFFD8B16A);

  /// Secondary text on dark background, soft borders, subtle waiting states.
  static const Color rose = Color(0xFFE9C9C4);

  /// Pure white surface for crisp contrast overlays when needed.
  static const Color white = Color(0xFFFFFFFF);

  /// Immersive brand background gradient from bordeaux to nuit.
  static const LinearGradient immersiveGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[bordeaux, nuit],
  );
}

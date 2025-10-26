import 'package:flutter/material.dart';

/// Constantes de dégradés de couleurs pour l'application vendor
class GradientColors {
  // Dégradé principal - Orange à Rouge
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFF67952), Color(0xFFE94057)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Dégradé secondaire - Bleu clair à Bleu foncé
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Dégradé d'action - Violet à Rose
  static const LinearGradient actionGradient = LinearGradient(
    colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Dégradé pour les cartes - Blanc à Gris très clair
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Colors.white, Color(0xFFF8F8F8)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Dégradé pour les succès - Vert clair à Vert foncé
  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF52C234), Color(0xFF056839)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Dégradé pour les avertissements - Jaune à Orange
  static const LinearGradient warningGradient = LinearGradient(
    colors: [Color(0xFFFFD200), Color(0xFFF7971E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Dégradé pour le fond d'écran - Blanc à Gris très clair
  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Colors.white, Color(0xFFF5F5F5)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

/// Constantes pour les ombres et effets de relief
class ElevationShadows {
  // Ombres légères pour les éléments peu élevés
  static List<BoxShadow> get light => [
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          offset: const Offset(0, 2),
          blurRadius: 4,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.02),
          offset: const Offset(0, 1),
          blurRadius: 2,
          spreadRadius: 0,
        ),
      ];

  // Ombres moyennes pour les éléments moyennement élevés
  static List<BoxShadow> get medium => [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          offset: const Offset(0, 4),
          blurRadius: 8,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          offset: const Offset(0, 2),
          blurRadius: 4,
          spreadRadius: 0,
        ),
      ];

  // Ombres fortes pour les éléments très élevés
  static List<BoxShadow> get high => [
        BoxShadow(
          color: Colors.black.withOpacity(0.12),
          offset: const Offset(0, 8),
          blurRadius: 16,
          spreadRadius: 0,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          offset: const Offset(0, 4),
          blurRadius: 8,
          spreadRadius: 0,
        ),
      ];
}

/// Constantes pour les rayons de bordure arrondis
class BorderRadii {
  static const double small = 4.0;
  static const double medium = 8.0;
  static const double large = 16.0;
  static const double extraLarge = 24.0;
}

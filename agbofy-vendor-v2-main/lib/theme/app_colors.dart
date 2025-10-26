import 'package:flutter/material.dart';

/// Palette de couleurs CRM - Dark Mode
class AppColors {
  // Backgrounds
  static const Color darkBg = Color(0xFF0A0F1C);
  static const Color darkBgLight = Color(0xFF141B2D);
  static const Color darkBgLighter = Color(0xFF1A2332);

  // Accents
  static const Color accentCyan = Color(0xFF38BDF8);
  static const Color accentCyanLight = Color(0xFF0EA5E9);
  static const Color accentCyanDark = Color(0xFF0284C7);

  // Text
  static const Color textPrimary = Color(0xFFE4E8F1);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textTertiary = Color(0xFF64748B);

  // Status Colors
  static const Color successGreen = Color(0xFF22C55E);
  static const Color successGreenLight = Color(0xFF86EFAC);
  static const Color warningOrange = Color(0xFFF59E0B);
  static const Color warningOrangeLight = Color(0xFFFCD34D);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color errorRedLight = Color(0xFFFCA5A5);
  static const Color infoBlue = Color(0xFF3B82F6);
  static const Color infoBlueLight = Color(0xFF93C5FD);

  // Borders & Dividers
  static const Color borderColor = Color(0xFF334155);
  static const Color dividerColor = Color(0xFF1E293B);

  // Glassmorphism
  static const Color glassLight = Color(0xFFFFFFFF);
  static const Color glassDark = Color(0xFF000000);

  // Gradients
  static const LinearGradient gradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [darkBg, darkBgLight],
  );

  static const LinearGradient gradientAccent = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentCyanLight, accentCyan],
  );

  static const LinearGradient gradientSuccess = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [successGreen, Color(0xFF16A34A)],
  );

  static const LinearGradient gradientWarning = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [warningOrange, Color(0xFFD97706)],
  );

  static const LinearGradient gradientError = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [errorRed, Color(0xFFDC2626)],
  );

  // Box Shadows
  static const List<BoxShadow> shadowGlass = [
    BoxShadow(
      color: Color(0x4D000000),
      blurRadius: 32,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> shadowNeon = [
    BoxShadow(
      color: Color(0x4D38BDF8),
      blurRadius: 20,
      offset: Offset(0, 0),
    ),
  ];

  static const List<BoxShadow> shadowNeumorphic = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 60,
      offset: Offset(20, 20),
    ),
    BoxShadow(
      color: Color(0x0DFFFFFF),
      blurRadius: 60,
      offset: Offset(-20, -20),
    ),
  ];

  static const List<BoxShadow> shadowElevated = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
}

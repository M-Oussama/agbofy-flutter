import 'dart:convert';

import 'package:flutter/material.dart';
import '../../core/theme_constants.dart';
import 'ThemeItem.dart';

class CustomTheme {
  final ThemeItem primary;
  final ThemeItem secondary;
  final ThemeItem ternary;
  final ThemeItem error;
  final ThemeItem success;
  final ThemeItem card;

  CustomTheme({
    required this.primary,
    required this.secondary,
    required this.ternary,
    required this.error,
    required this.success,
    required this.card,
  });

  // Création d'un thème par défaut avec des dégradés et effets de relief
  factory CustomTheme.defaultTheme() {
    return CustomTheme(
      primary: ThemeItem(
        textColor: Colors.white,
        surfaceColor: const Color(0xFFF67952),
        gradient: GradientColors.primaryGradient,
        shadows: ElevationShadows.medium,
      ),
      secondary: ThemeItem(
        textColor: Colors.white,
        surfaceColor: const Color(0xFF4FACFE),
        gradient: GradientColors.secondaryGradient,
        shadows: ElevationShadows.medium,
      ),
      ternary: ThemeItem(
        textColor: Colors.white,
        surfaceColor: const Color(0xFF8E2DE2),
        gradient: GradientColors.actionGradient,
        shadows: ElevationShadows.medium,
      ),
      error: ThemeItem(
        textColor: Colors.white,
        surfaceColor: const Color(0xFFFF3B30),
        gradient: const LinearGradient(
          colors: [Color(0xFFFF3B30), Color(0xFFFF6B60)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shadows: ElevationShadows.medium,
      ),
      success: ThemeItem(
        textColor: Colors.white,
        surfaceColor: const Color(0xFF52C234),
        gradient: GradientColors.successGradient,
        shadows: ElevationShadows.medium,
      ),
      card: ThemeItem(
        textColor: Colors.black87,
        surfaceColor: Colors.white,
        gradient: GradientColors.cardGradient,
        shadows: ElevationShadows.light,
      ),
    );
  }

  CustomTheme copyWith({
    ThemeItem? primary,
    ThemeItem? secondary,
    ThemeItem? ternary,
    ThemeItem? error,
    ThemeItem? success,
    ThemeItem? card,
  }) {
    return CustomTheme(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      ternary: ternary ?? this.ternary,
      error: error ?? this.error,
      success: success ?? this.success,
      card: card ?? this.card,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'primary': primary.toMap(),
      'secondary': secondary.toMap(),
      'ternary': ternary.toMap(),
      'error': error.toMap(),
      'success': success.toMap(),
      'card': card.toMap(),
    };
  }

  factory CustomTheme.fromMap(Map<String, dynamic> map) {
    return CustomTheme(
      primary: ThemeItem.fromMap(map['primary']),
      secondary: ThemeItem.fromMap(map['secondary']),
      ternary: ThemeItem.fromMap(map['ternary']),
      error: ThemeItem.fromMap(map['error']),
      success: map['success'] != null 
          ? ThemeItem.fromMap(map['success']) 
          : ThemeItem(
              textColor: Colors.white,
              surfaceColor: const Color(0xFF52C234),
            ),
      card: map['card'] != null 
          ? ThemeItem.fromMap(map['card']) 
          : ThemeItem(
              textColor: Colors.black87,
              surfaceColor: Colors.white,
            ),
    );
  }

  String toJson() => json.encode(toMap());

  factory CustomTheme.fromJson(String source) =>
      CustomTheme.fromMap(json.decode(source));
}

import 'dart:convert';

import 'package:flutter/material.dart';

class ThemeItem {
  final Color textColor;
  final Color surfaceColor;
  final LinearGradient? gradient;
  final List<BoxShadow>? shadows;

  ThemeItem({
    required this.textColor,
    required this.surfaceColor,
    this.gradient,
    this.shadows,
  });

  ThemeItem copyWith({
    Color? textColor,
    Color? surfaceColor,
    LinearGradient? gradient,
    List<BoxShadow>? shadows,
  }) {
    return ThemeItem(
      textColor: textColor ?? this.textColor,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      gradient: gradient ?? this.gradient,
      shadows: shadows ?? this.shadows,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'text': textColor.value,
      'surface': surfaceColor.value,
      // Note: gradient et shadows ne sont pas sérialisés car ils sont complexes
      // et seront définis programmatiquement
    };
  }

  factory ThemeItem.fromMap(Map<String, dynamic> map) {
    return ThemeItem(
      textColor: Color(map['text']),
      surfaceColor: Color(map['surface']),
      // gradient et shadows seront définis programmatiquement
    );
  }

  String toJson() => json.encode(toMap());

  factory ThemeItem.fromJson(String source) =>
      ThemeItem.fromMap(json.decode(source));
}

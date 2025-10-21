import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/models/Shop.dart';

import '../../constants.dart';

/// {@template brightness_cubit}
/// A simple [Cubit] which manages the [ThemeData] as its state.
/// {@endtemplate}
class ThemeCubit extends Cubit<ThemeData> {
  /// {@macro brightness_cubit}
  ThemeCubit() : super(_lightTheme);

  static final baseTheme = ThemeData(
    useMaterial3: false,
    scaffoldBackgroundColor: bgColor,
    primarySwatch: Colors.blue,
    fontFamily: "Gordita",
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.black54),
    ),
    inputDecorationTheme: InputDecorationTheme(
      fillColor: Colors.white,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 0),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: primaryColor,
          width: 1,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Colors.black12,
        ),
      ),
    ),
  );
  static final _lightTheme = baseTheme.copyWith(
    brightness: Brightness.light,
    textTheme: baseTheme.textTheme.copyWith(),
    switchTheme: baseTheme.switchTheme.copyWith(),
    appBarTheme: baseTheme.appBarTheme.copyWith(),
    colorScheme: baseTheme.colorScheme.copyWith(),
  );

  static final _darkTheme = baseTheme.copyWith(
    brightness: Brightness.dark,
  );

  /// Toggles the current brightness between light and dark.
  void toggleTheme() {
    emit(state.brightness == Brightness.dark ? _lightTheme : _darkTheme);
  }
  /// Toggles the current brightness between light and dark.
  void updateColors(Shop shop) {

  }
}

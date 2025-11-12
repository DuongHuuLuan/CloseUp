import 'package:flutter/material.dart';

class AppColors {
  // Các màu nền
  // static const Color primary = Color(0xFF2E7D32);
  static const Color primary = Color(0xFF609CEF);
  static const Color onPrimary = Colors.white;
  // static const Color secondary = Color(0xFF66BB6A);
  static const Color secondary = Color(0xFF8CC8F5);
  static const Color onSecondary = Colors.black;
  static const Color error = Color(0xFFD32F2F);
  static const Color onError = Colors.white;
  static const Color gold = Colors.amber;
  static const Color light = Colors.white;
  static const Color dark = Colors.black;

  static const colorSchemeLight = ColorScheme.light(
    primary: primary,
    onPrimary: onPrimary,
    secondary: secondary,
    onSecondary: onSecondary,
    error: error,
    onError: onError,
    surface: Colors.white,
    onSurface: Colors.black,
    onSurfaceVariant: Color(0xFF616161),
    inverseSurface: Colors.black,
    onInverseSurface: Color(0xFFDDDDDD),
  );

  static const colorSchemeDark = ColorScheme.dark(
    primary: primary,
    onPrimary: onPrimary,
    secondary: secondary,
    onSecondary: onSecondary,
    error: error,
    onError: onError,
    surface: Colors.black,
    onSurface: Colors.white,
    onSurfaceVariant: Color(0x8AFFFFFF),
    inverseSurface: Colors.white,
    onInverseSurface: Color(0xFF333333),
  );
}

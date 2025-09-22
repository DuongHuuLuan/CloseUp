import 'package:flutter/material.dart';
import 'colors.dart';

class AppThemes {
  /// Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: AppColors.colorSchemeLight,
      scaffoldBackgroundColor: AppColors.light,

      appBarTheme: AppBarTheme(
        leadingWidth: 37.5,
        backgroundColor: AppColors.colorSchemeLight.surface,
        foregroundColor: AppColors.colorSchemeLight.onSurface,
        elevation: 0,
        centerTitle: true,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.colorSchemeLight.surface,
          foregroundColor: AppColors.colorSchemeLight.onSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  /// Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: AppColors.colorSchemeDark,
      scaffoldBackgroundColor: AppColors.dark,

      appBarTheme: AppBarTheme(
        leadingWidth: 40,
        backgroundColor: AppColors.colorSchemeDark.surface,
        foregroundColor: AppColors.colorSchemeDark.onSurface,
        elevation: 0,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.colorSchemeDark.primary,
          foregroundColor: AppColors.colorSchemeDark.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  static ThemeData theme(BuildContext context) => Theme.of(context);
  static ColorScheme colors(BuildContext context) => theme(context).colorScheme;
}

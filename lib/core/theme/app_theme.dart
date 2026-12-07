import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  final AppColors appColors;
  AppTheme(this.appColors);

  ThemeData get theme => ThemeData(
    brightness: appColors.brightness,
    scaffoldBackgroundColor: appColors.scaffoldBackground,
    colorScheme: ColorScheme(
      brightness: appColors.brightness,
      primary: appColors.primaryColor,
      onPrimary: appColors.onPrimaryColor,
      secondary: appColors.secondaryColor,
      onSecondary: appColors.onSecondaryColor,
      error: appColors.errorColor,
      onError: appColors.onErrorColor,
      surface: appColors.surfaceColor,
      onSurface: appColors.onSurfaceColor,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: appColors.surfaceColor,
      foregroundColor: appColors.onSurfaceColor,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: appColors.primaryColor,
        foregroundColor: appColors.onPrimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        color: appColors.onSurfaceColor,
        fontWeight: FontWeight.w700,
        fontSize: 18,
      ),
      bodyMedium: TextStyle(
        color: appColors.textSecondary,
        fontWeight: FontWeight.w400,
        fontSize: 14,
      ),
      bodySmall: TextStyle(
        color: appColors.textMuted,
        fontWeight: FontWeight.w400,
        fontSize: 12.5,
      ),
      labelLarge: TextStyle(
        color: appColors.onPrimaryColor,
        fontWeight: FontWeight.w600,
        fontSize: 15,
      ),
    ),
  );
}
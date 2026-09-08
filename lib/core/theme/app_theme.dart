import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/constants/app_constants.dart';
import 'app_typography.dart';

abstract class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.deepRust,
        primary: AppColors.deepRust,
        secondary: AppColors.warmTerracotta,
        tertiary: AppColors.terracottaAmber,
        surface: AppColors.surfaceWhite,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.warmCream,
      textTheme: AppTypography.textTheme(context),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.deepRust,
        foregroundColor: AppColors.surfaceWhite,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.warmTerracotta,
          foregroundColor: AppColors.surfaceWhite,
          minimumSize: const Size.fromHeight(AppConstants.minTouchTargetSize),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.warmSand.withValues(alpha: 0.3),
        labelStyle: const TextStyle(color: AppColors.deepBronze, fontWeight: FontWeight.w600),
        selectedColor: AppColors.terracottaAmber,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceWhite,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        ),
      ),
    );
  }
}

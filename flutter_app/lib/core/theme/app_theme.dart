import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Delivery App Design System - Theme
/// Visual Identity & Component Library
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        primaryContainer: AppColors.primaryLight,
        onPrimaryContainer: AppColors.primaryDark,
        secondary: AppColors.success,
        onSecondary: Colors.white,
        tertiary: AppColors.warning,
        error: AppColors.error,
        onError: Colors.white,
        surface: AppColors.background,
        onSurface: AppColors.textPrimary,
        onSurfaceVariant: AppColors.textSecondary,
        outline: AppColors.border,
      ),
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: GoogleFonts.prompt(
          textStyle: AppTypography.headingSmall,
          color: AppColors.textPrimary,
        ),
        iconTheme: const IconThemeData(
          color: AppColors.textPrimary,
          size: 24,
        ),
      ),
      textTheme: _buildTextTheme(AppColors.textPrimary),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.prompt(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        labelStyle: GoogleFonts.prompt(
          textStyle: AppTypography.bodyMedium,
          color: AppColors.textSecondary,
        ),
        hintStyle: GoogleFonts.prompt(
          textStyle: AppTypography.bodyMedium,
          color: AppColors.textHint,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return AppColors.gray300;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary;
          }
          return AppColors.gray200;
        }),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary;
          }
          return AppColors.gray300;
        }),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: AppColors.surface,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }

  static TextTheme _buildTextTheme(Color textColor) {
    return TextTheme(
      displayLarge: GoogleFonts.prompt(
        textStyle: AppTypography.headingLarge,
        color: textColor,
      ),
      displayMedium: GoogleFonts.prompt(
        textStyle: AppTypography.headingMedium,
        color: textColor,
      ),
      displaySmall: GoogleFonts.prompt(
        textStyle: AppTypography.headingSmall,
        color: textColor,
      ),
      headlineMedium: GoogleFonts.prompt(
        textStyle: AppTypography.subheadingLarge,
        color: textColor,
      ),
      headlineSmall: GoogleFonts.prompt(
        textStyle: AppTypography.subheadingMedium,
        color: textColor,
      ),
      titleLarge: GoogleFonts.prompt(
        textStyle: AppTypography.subheadingLarge,
        color: textColor,
      ),
      titleMedium: GoogleFonts.prompt(
        textStyle: AppTypography.subheadingMedium,
        color: textColor,
      ),
      titleSmall: GoogleFonts.prompt(
        textStyle: AppTypography.subheadingSmall,
        color: textColor,
      ),
      bodyLarge: GoogleFonts.prompt(
        textStyle: AppTypography.bodyLarge,
        color: textColor,
      ),
      bodyMedium: GoogleFonts.prompt(
        textStyle: AppTypography.bodyMedium,
        color: textColor,
      ),
      bodySmall: GoogleFonts.prompt(
        textStyle: AppTypography.bodySmall,
        color: textColor,
      ),
      labelLarge: GoogleFonts.prompt(
        textStyle: AppTypography.bodyMedium,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
      labelMedium: GoogleFonts.prompt(
        textStyle: AppTypography.caption,
        color: textColor,
      ),
      labelSmall: GoogleFonts.prompt(
        textStyle: AppTypography.overline,
        color: textColor,
      ),
    );
  }
}

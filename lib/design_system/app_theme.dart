import 'package:flutter/material.dart';

import 'tokens/app_tokens.dart';

/// Tema do app montado só a partir dos tokens.
/// Componentes do design system não dependem do tema para a aparência
/// (usam tokens direto); o tema cobre widgets Material soltos e o texto padrão.
abstract final class AppTheme {
  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.surfacePressed,
      onPrimaryContainer: AppColors.primaryPressed,
      secondary: AppColors.textPrimary,
      onSecondary: AppColors.onPrimary,
      error: AppColors.error,
      onError: AppColors.onPrimary,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      onSurfaceVariant: AppColors.textMuted,
      surfaceContainerHighest: AppColors.surfaceMuted,
      outline: AppColors.border,
      outlineVariant: AppColors.borderSubtle,
    );

    final textTheme = TextTheme(
      displayLarge: AppTextStyles.display.bold,
      displayMedium: AppTextStyles.h1.bold,
      displaySmall: AppTextStyles.h2.bold,
      headlineLarge: AppTextStyles.h3.bold,
      headlineMedium: AppTextStyles.h4.bold,
      headlineSmall: AppTextStyles.h5.bold,
      titleLarge: AppTextStyles.title.bold,
      titleMedium: AppTextStyles.body.semibold,
      titleSmall: AppTextStyles.bodySmall.semibold,
      bodyLarge: AppTextStyles.body.regular,
      bodyMedium: AppTextStyles.bodySmall.regular,
      bodySmall: AppTextStyles.caption.regular,
      labelLarge: AppTextStyles.body.medium,
      labelMedium: AppTextStyles.bodySmall.medium,
      labelSmall: AppTextStyles.caption.medium,
    ).apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: AppTextStyleSet.fontFamily,
      textTheme: textTheme,
      scaffoldBackgroundColor: AppColors.background,
      dividerColor: AppColors.borderSubtle,
      cardTheme: const CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.cardAll),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceMuted,
        hintStyle: AppTextStyles.bodySmall.regular.copyWith(
          color: AppColors.placeholder,
        ),
        border: const OutlineInputBorder(
          borderRadius: AppRadius.inputAll,
          borderSide: BorderSide.none,
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: AppRadius.inputAll,
          borderSide: BorderSide.none,
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: AppRadius.inputAll,
          borderSide: BorderSide(
            color: AppColors.focusRing,
            width: AppSizes.focusBorderWidth,
          ),
        ),
      ),
    );
  }
}

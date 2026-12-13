import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Variantes da página Button do Figma.
/// `info`: azul claro (botão do 2º banner da Home).
enum AppButtonVariant { primary, secondary, minimal, info }

/// Tamanhos da página Button + o botão dos cards (web).
enum AppButtonSize {
  small(
    height: AppSizes.buttonHeightSmall,
    paddingHorizontal: AppSizes.buttonPaddingHorizontalSmall,
    iconSize: AppSizes.iconSm,
    text: AppTextStyles.caption,
  ),
  medium(
    height: AppSizes.buttonHeightMedium,
    paddingHorizontal: AppSizes.buttonPaddingHorizontalMedium,
    iconSize: AppSizes.iconSm,
    text: AppTextStyles.caption,
  ),
  large(
    height: AppSizes.buttonHeightLarge,
    paddingHorizontal: AppSizes.buttonPaddingHorizontalLarge,
    iconSize: AppSizes.iconMd,
    text: AppTextStyles.body,
  ),
  card(
    height: AppSizes.buttonHeightCard,
    paddingHorizontal: AppSizes.buttonPaddingHorizontalCard,
    iconSize: AppSizes.iconMd,
    text: AppTextStyles.body,
  );

  const AppButtonSize({
    required this.height,
    required this.paddingHorizontal,
    required this.iconSize,
    required this.text,
  });

  final double height;
  final double paddingHorizontal;
  final double iconSize;
  final AppTextStyleSet text;

  TextStyle get textStyle => text.semibold;
}

/// Cores de um botão num conjunto de estados. Referência: tamanho Medium.
@immutable
class AppButtonColors {
  const AppButtonColors({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;

  /// null = sem borda.
  final Color? border;

  static const _transparent = Color(0x00000000);

  static AppButtonColors resolve(
    AppButtonVariant variant,
    Set<WidgetState> states,
  ) {
    final disabled = states.contains(WidgetState.disabled);
    final pressed = !disabled && states.contains(WidgetState.pressed);
    final hovered = !disabled && states.contains(WidgetState.hovered);
    final focused = !disabled && states.contains(WidgetState.focused);

    switch (variant) {
      case AppButtonVariant.primary:
        return AppButtonColors(
          background: disabled
              ? AppColors.primaryDisabled
              : pressed
                  ? AppColors.primaryPressed
                  : AppColors.primary,
          foreground: AppColors.onPrimary,
          border: focused ? AppColors.focusRing : null,
        );
      case AppButtonVariant.secondary:
        return AppButtonColors(
          background: pressed ? AppColors.surfacePressed : AppColors.surface,
          foreground: disabled
              ? AppColors.textDisabled
              : (pressed || hovered)
                  ? AppColors.textPrimary
                  : AppColors.textMuted,
          border: disabled
              ? AppColors.borderSubtle
              : pressed
                  ? AppColors.border
                  : focused
                      ? AppColors.focusRing
                      : hovered
                          ? AppColors.borderHover
                          : AppColors.border,
        );
      case AppButtonVariant.info:
        return AppButtonColors(
          background: disabled
              ? AppColors.infoDisabled
              : pressed
                  ? AppColors.infoPressed
                  : AppColors.info,
          foreground: AppColors.onPrimary,
          border: focused ? AppColors.focusRing : null,
        );
      case AppButtonVariant.minimal:
        return AppButtonColors(
          background: pressed
              ? AppColors.surfacePressed
              : hovered
                  ? AppColors.surface
                  : _transparent,
          foreground: disabled
              ? AppColors.textDisabled
              : (pressed || hovered || focused)
                  ? AppColors.textPrimary
                  : AppColors.textMuted,
          border: focused ? AppColors.focusRing : null,
        );
    }
  }

  @override
  bool operator ==(Object other) =>
      other is AppButtonColors &&
      other.background == background &&
      other.foreground == foreground &&
      other.border == border;

  @override
  int get hashCode => Object.hash(background, foreground, border);

  @override
  String toString() =>
      'AppButtonColors(background: $background, foreground: $foreground, border: $border)';
}

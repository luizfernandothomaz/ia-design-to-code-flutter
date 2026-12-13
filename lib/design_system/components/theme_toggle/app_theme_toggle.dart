import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_icon/app_icon.dart';

/// Alternador claro/escuro: sol e lua numa pílula; o lado ativo fica com
/// botão primary.
class AppThemeToggle extends StatelessWidget {
  const AppThemeToggle({
    super.key,
    required this.isDark,
    required this.onChanged,
    this.semanticLabel = 'Dark Mode',
  });

  final bool isDark;
  final ValueChanged<bool>? onChanged;
  final String semanticLabel;

  Widget _knob(AppIcons icon, bool active) => Container(
    width: AppSizes.themeToggleKnobSize,
    height: AppSizes.themeToggleKnobSize,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: active ? AppColors.primary : null,
      shape: BoxShape.circle,
    ),
    child: AppIcon(
      icon,
      size: AppSizes.iconSm,
      color: active ? AppColors.onPrimary : AppColors.textSecondary,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: isDark,
      label: semanticLabel,
      onTap: onChanged == null ? null : () => onChanged!(!isDark),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged == null ? null : () => onChanged!(!isDark),
        child: Container(
          padding: const EdgeInsets.all(AppSizes.themeTogglePadding),
          decoration: const BoxDecoration(
            color: AppColors.surfaceMuted,
            borderRadius: AppRadius.fullAll,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _knob(AppIcons.sunBold, !isDark),
              const SizedBox(width: AppSizes.themeTogglePadding),
              _knob(AppIcons.moonLinear, isDark),
            ],
          ),
        ),
      ),
    );
  }
}

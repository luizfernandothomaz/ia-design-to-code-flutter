import 'package:flutter/material.dart';

import '../../tokens/app_tokens.dart';
import '../app_icon/app_icon.dart';

/// Busca em pílula da barra do topo: lupa, texto e botão de filtro opcional.
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.hint,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onFilter,
    this.filterSemanticLabel = 'Filter',
  });

  final String hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Toque no ícone de filtro. null esconde o ícone.
  final VoidCallback? onFilter;
  final String filterSemanticLabel;

  static final _textStyle =
      AppTextStyles.bodySmall.medium.copyWith(color: AppColors.textPrimary);
  static final _hintStyle =
      AppTextStyles.bodySmall.medium.copyWith(color: AppColors.textMuted);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.searchHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.searchPaddingHorizontal,
      ),
      decoration: BoxDecoration(
        borderRadius: AppRadius.fullAll,
        border: Border.all(
          color: AppColors.divider,
          width: AppSizes.controlBorderWidth,
        ),
      ),
      child: Row(
        children: [
          const AppIcon(AppIcons.searchNormalLinear, color: AppColors.textMuted),
          const SizedBox(width: AppSizes.searchIconGap),
          Expanded(
            child: Material(
              type: MaterialType.transparency,
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                onSubmitted: onSubmitted,
                textInputAction: TextInputAction.search,
                style: _textStyle,
                cursorColor: AppColors.primary,
                decoration: InputDecoration.collapsed(
                  hintText: hint,
                  hintStyle: _hintStyle,
                ),
              ),
            ),
          ),
          if (onFilter != null) ...[
            const SizedBox(width: AppSizes.searchIconGap),
            Semantics(
              button: true,
              label: filterSemanticLabel,
              onTap: onFilter,
              excludeSemantics: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onFilter,
                child: const AppIcon(
                  AppIcons.setting4Linear,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

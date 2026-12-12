import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_icon/app_icon.dart';
import '../app_text_field/app_field_style.dart';

export '../app_text_field/app_field_style.dart';

/// Campo de seleção (Locations, Date, Time). Mostra o valor ou o hint e uma seta;
/// abrir a lista/calendário fica a cargo da tela, via [onTap].
class AppSelectField extends StatelessWidget {
  const AppSelectField({
    super.key,
    this.label,
    required this.hint,
    this.value,
    required this.onTap,
    this.size = AppFieldSize.regular,
    this.background = AppFieldBackground.muted,
  });

  final String? label;
  final String hint;
  final String? value;

  /// null = desabilitado.
  final VoidCallback? onTap;
  final AppFieldSize size;
  final AppFieldBackground background;

  @override
  Widget build(BuildContext context) {
    final hasValue = value != null;
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: label,
      value: value ?? hint,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AppFieldFrame(
          label: label,
          size: size,
          background: background,
          paddingRight: AppSizes.selectPaddingRight,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value ?? hint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hasValue ? size.textStyle : size.hintStyle,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              const AppIcon(
                AppIcons.arrowDown1Linear,
                size: AppSizes.iconSm,
                color: AppColors.placeholder,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

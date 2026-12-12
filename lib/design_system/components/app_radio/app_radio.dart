import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Cor do radio. `info` = Drop-Off na Rental Info.
enum AppRadioTone {
  primary(AppColors.primary, AppColors.primarySoft),
  info(AppColors.info, AppColors.infoSoft);

  const AppRadioTone(this.color, this.ring);
  final Color color;
  final Color ring;
}

/// Radio com rótulo opcional. Selecionado: anel claro (tom 100) + ponto da cor.
class AppRadio extends StatelessWidget {
  const AppRadio({
    super.key,
    required this.selected,
    required this.onSelected,
    this.label,
    this.tone = AppRadioTone.primary,
  });

  final bool selected;

  /// null = sem interação (indicador).
  final VoidCallback? onSelected;
  final String? label;
  final AppRadioTone tone;

  static final _labelStyle =
      AppTextStyles.body.medium.copyWith(color: AppColors.textPrimary);

  @override
  Widget build(BuildContext context) {
    final circle = Container(
      width: AppSizes.radioSize,
      height: AppSizes.radioSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? tone.ring : AppColors.surface,
        border: selected
            ? null
            : Border.all(
                color: AppColors.border,
                width: AppSizes.controlBorderWidth,
              ),
      ),
      child: selected
          ? Container(
              width: AppSizes.radioDotSize,
              height: AppSizes.radioDotSize,
              decoration: BoxDecoration(shape: BoxShape.circle, color: tone.color),
            )
          : null,
    );

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      enabled: onSelected != null,
      label: label,
      onTap: onSelected,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onSelected,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            circle,
            if (label != null) ...[
              const SizedBox(width: AppSizes.radioLabelGap),
              Text(label!, style: _labelStyle),
            ],
          ],
        ),
      ),
    );
  }
}

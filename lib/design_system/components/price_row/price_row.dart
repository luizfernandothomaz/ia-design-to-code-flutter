import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_density.dart';

export '../app_density.dart';

/// Linha de valor do resumo: rótulo à esquerda, valor à direita
/// ("Subtotal  $80.00"). `PriceRow.total` é o total: título + legenda à
/// esquerda e valor grande à direita.
class PriceRow extends StatelessWidget {
  const PriceRow({
    super.key,
    required this.label,
    required this.value,
    this.density = AppDensity.regular,
  })  : caption = null,
        isTotal = false;

  const PriceRow.total({
    super.key,
    required this.label,
    required this.value,
    this.caption,
    this.density = AppDensity.regular,
  }) : isTotal = true;

  final String label;
  final String value;

  /// Legenda abaixo do título do total (ex.: "Overall price and includes
  /// rental discount").
  final String? caption;
  final bool isTotal;
  final AppDensity density;

  bool get _regular => density == AppDensity.regular;

  TextStyle get labelStyle => isTotal
      ? (_regular ? AppTextStyles.h5 : AppTextStyles.body)
          .bold
          .copyWith(color: AppColors.textPrimary)
      : (_regular ? AppTextStyles.body : AppTextStyles.caption)
          .medium
          .copyWith(color: AppColors.textSecondary);

  TextStyle get captionStyle =>
      (_regular ? AppTextStyles.bodySmall : AppTextStyles.caption)
          .medium
          .copyWith(color: AppColors.textSecondary);

  TextStyle get valueStyle => isTotal
      ? (_regular ? AppTextStyles.h3 : AppTextStyles.h5)
          .bold
          .copyWith(color: AppColors.textPrimary)
      : AppTextStyles.body.semibold.copyWith(color: AppColors.textPrimary);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: labelStyle),
              if (caption != null) Text(caption!, style: captionStyle),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Text(value, style: valueStyle),
      ],
    );
  }
}

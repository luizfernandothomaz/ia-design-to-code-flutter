import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_density.dart';

export '../app_density.dart';

/// Preço por período: "$80.00/ day", com o preço antigo riscado abaixo
/// quando houver desconto. Os valores chegam já formatados.
class PriceTag extends StatelessWidget {
  const PriceTag({
    super.key,
    required this.price,
    required this.period,
    this.oldPrice,
    this.density = AppDensity.regular,
    this.large = false,
  });

  /// Ex.: `$80.00` (a barra é desenhada pelo componente).
  final String price;

  /// Ex.: `day`.
  final String period;

  /// Ex.: `$100.00`. Aparece riscado.
  final String? oldPrice;
  final AppDensity density;

  /// Preço em destaque (painel do carro da Detail): h4 e período em body.
  final bool large;

  TextStyle get priceStyle => switch (density) {
    _ when large => AppTextStyles.h4.bold,
    AppDensity.regular => AppTextStyles.h5.bold,
    AppDensity.compact => AppTextStyles.body.bold,
  }.copyWith(color: AppColors.textPrimary);

  TextStyle get periodStyle => switch (density) {
    _ when large => AppTextStyles.body.bold,
    AppDensity.regular => AppTextStyles.bodySmall.bold,
    AppDensity.compact => AppTextStyles.caption.bold,
  }.copyWith(color: AppColors.textSecondary);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text('$price/', style: priceStyle),
            const SizedBox(width: AppSizes.pricePeriodGap),
            Text(period, style: periodStyle),
          ],
        ),
        if (oldPrice != null)
          Text(
            oldPrice!,
            style: periodStyle.copyWith(
              decoration: TextDecoration.lineThrough,
              decorationColor: AppColors.textSecondary,
            ),
          ),
      ],
    );
  }
}

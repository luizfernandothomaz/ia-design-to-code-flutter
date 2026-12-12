import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_density.dart';
import '../app_icon/app_icon.dart';

export '../app_density.dart';
export '../app_icon/app_icon.dart';

/// Spec do carro: ícone + texto (ex.: combustível "90L", câmbio, pessoas).
class CarSpecItem extends StatelessWidget {
  const CarSpecItem({
    super.key,
    required this.icon,
    required this.label,
    this.density = AppDensity.regular,
  });

  final AppIcons icon;
  final String label;
  final AppDensity density;

  double get iconSize => switch (density) {
    AppDensity.regular => AppSizes.carSpecIconSize,
    AppDensity.compact => AppSizes.carSpecIconSizeCompact,
  };

  TextStyle get textStyle => switch (density) {
    AppDensity.regular => AppTextStyles.bodySmall.medium,
    AppDensity.compact => AppTextStyles.caption.medium,
  }.copyWith(color: AppColors.textSecondary);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(icon, size: iconSize, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.carSpecGap),
        Text(label, style: textStyle, maxLines: 1),
      ],
    );
  }
}

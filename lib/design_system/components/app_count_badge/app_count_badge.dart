import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Selo com um número ao lado de um título (ex.: "Reviews 13"): fundo primary,
/// texto branco, altura 28 e largura pelo texto.
class AppCountBadge extends StatelessWidget {
  const AppCountBadge({super.key, required this.count});

  final int count;

  static final textStyle = AppTextStyles.bodySmall.semibold.copyWith(
    color: AppColors.onPrimary,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.countBadgeHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.countBadgePaddingHorizontal,
      ),
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: AppRadius.buttonAll,
      ),
      child: Text('$count', style: textStyle),
    );
  }
}

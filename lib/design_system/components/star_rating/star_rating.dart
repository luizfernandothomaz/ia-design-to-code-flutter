import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_density.dart';
import '../app_icon/app_icon.dart';

export '../app_density.dart';

/// Avaliação em estrelas: [rating] cheias em `rating`, o resto em contorno
/// `textSecondary`. Só leitura.
class StarRating extends StatelessWidget {
  const StarRating({
    super.key,
    required this.rating,
    this.max = 5,
    this.density = AppDensity.regular,
  }) : assert(rating >= 0 && rating <= max);

  final int rating;
  final int max;
  final AppDensity density;

  double get starSize => switch (density) {
    AppDensity.regular => AppSizes.ratingStarSize,
    AppDensity.compact => AppSizes.ratingStarSizeCompact,
  };

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$rating of $max stars',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < max; i++) ...[
            if (i > 0) const SizedBox(width: AppSizes.ratingStarGap),
            AppIcon(
              i < rating ? AppIcons.starBold : AppIcons.starLinear,
              size: starSize,
              color: i < rating ? AppColors.rating : AppColors.textSecondary,
            ),
          ],
        ],
      ),
    );
  }
}

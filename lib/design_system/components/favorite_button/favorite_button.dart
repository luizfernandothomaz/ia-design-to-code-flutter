import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_density.dart';
import '../app_icon/app_icon.dart';

export '../app_density.dart';

/// Coração de favorito: cheio em `favorite` quando marcado, contorno em
/// `textSecondary` quando não.
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onChanged,
    this.density = AppDensity.regular,
    this.semanticLabel = 'Favorite',
  });

  final bool isFavorite;

  /// Recebe o novo valor. `null` desabilita.
  final ValueChanged<bool>? onChanged;
  final AppDensity density;
  final String semanticLabel;

  double get size => switch (density) {
    AppDensity.regular => AppSizes.favoriteSize,
    AppDensity.compact => AppSizes.favoriteSizeCompact,
  };

  @override
  Widget build(BuildContext context) {
    final onTap = onChanged == null ? null : () => onChanged!(!isFavorite);
    return Semantics(
      button: true,
      toggled: isFavorite,
      enabled: onChanged != null,
      label: semanticLabel,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AppIcon(
          isFavorite ? AppIcons.heartBold : AppIcons.heartLinear,
          size: size,
          color: isFavorite ? AppColors.favorite : AppColors.textSecondary,
        ),
      ),
    );
  }
}

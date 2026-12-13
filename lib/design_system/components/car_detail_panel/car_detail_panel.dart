import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_button/app_button.dart';
import '../favorite_button/favorite_button.dart';
import '../price_tag/price_tag.dart';
import '../star_rating/star_rating.dart';

/// Uma linha de especificação: rótulo à esquerda, valor à direita.
class CarDetailSpec {
  const CarDetailSpec(this.label, this.value);

  final String label;
  final String value;
}

/// Painel do carro da Detail web: nome, favorito, avaliação, descrição,
/// especificações em 2 colunas, preço e botão. O preço e o botão ficam no
/// fim da altura dada pelo pai (ou logo após as specs, sem altura).
class CarDetailPanel extends StatelessWidget {
  const CarDetailPanel({
    super.key,
    required this.name,
    required this.rating,
    required this.reviewsLabel,
    required this.description,
    required this.specs,
    required this.price,
    required this.period,
    required this.isFavorite,
    required this.onFavoriteChanged,
    required this.actionLabel,
    required this.onAction,
    this.oldPrice,
    this.actionKey,
  });

  final String name;
  final int rating;

  /// Ex.: "440+ Reviewer".
  final String reviewsLabel;
  final String description;

  /// Lidas em pares: [0] e [1] na primeira linha, [2] e [3] na segunda...
  final List<CarDetailSpec> specs;
  final String price;
  final String period;
  final String? oldPrice;
  final bool isFavorite;
  final ValueChanged<bool>? onFavoriteChanged;
  final String actionLabel;
  final VoidCallback? onAction;
  final Key? actionKey;

  static final nameStyle = AppTextStyles.h3.bold.copyWith(
    color: AppColors.textPrimary,
  );
  static final reviewsStyle = AppTextStyles.bodySmall.medium.copyWith(
    color: AppColors.textMuted,
  );
  static final descriptionStyle = AppTextStyles.h5.regular.copyWith(
    color: AppColors.textMuted,
  );
  static final specLabelStyle = AppTextStyles.h5.medium.copyWith(
    color: AppColors.textSecondary,
  );
  static final specValueStyle = AppTextStyles.h5.semibold.copyWith(
    color: AppColors.textMuted,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.carDetailPadding),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.cardAll,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => Column(
          mainAxisSize: constraints.hasBoundedHeight
              ? MainAxisSize.max
              : MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(name, style: nameStyle),
                  ),
                ),
                FavoriteButton(
                  isFavorite: isFavorite,
                  onChanged: onFavoriteChanged,
                ),
              ],
            ),
            const SizedBox(height: AppSizes.carDetailNameGap),
            Row(
              children: [
                StarRating(rating: rating),
                const SizedBox(width: AppSizes.carDetailRatingGap),
                Text(reviewsLabel, style: reviewsStyle),
              ],
            ),
            const SizedBox(height: AppSizes.carDetailDescriptionGap),
            Text(description, style: descriptionStyle),
            const SizedBox(height: AppSizes.carDetailSpecsGap),
            for (var i = 0; i < specs.length; i += 2) ...[
              if (i > 0) const SizedBox(height: AppSizes.carDetailSpecRowGap),
              Row(
                children: [
                  Expanded(child: _spec(specs[i])),
                  const SizedBox(width: AppSizes.carDetailSpecColumnGap),
                  Expanded(
                    child: i + 1 < specs.length
                        ? _spec(specs[i + 1])
                        : const SizedBox(),
                  ),
                ],
              ),
            ],
            if (constraints.hasBoundedHeight)
              const Spacer()
            else
              const SizedBox(height: AppSizes.carDetailSpecsGap),
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: PriceTag(
                      price: price,
                      period: period,
                      oldPrice: oldPrice,
                      large: true,
                    ),
                  ),
                ),
                AppButton(
                  key: actionKey,
                  label: actionLabel,
                  size: AppButtonSize.large,
                  onPressed: onAction,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _spec(CarDetailSpec spec) => Row(
    children: [
      Expanded(child: Text(spec.label, style: specLabelStyle)),
      Text(spec.value, style: specValueStyle),
    ],
  );
}

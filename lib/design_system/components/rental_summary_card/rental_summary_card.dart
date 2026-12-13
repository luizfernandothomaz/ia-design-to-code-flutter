import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_card/app_card.dart';
import '../app_divider/app_divider.dart';
import '../star_rating/star_rating.dart';
import '../section_header/section_header.dart';

/// Card "Rental Summary" da Payment: cabeçalho, foto e nome do carro com
/// avaliação, divisória, linhas de preço, campo de cupom e total.
class RentalSummaryCard extends StatelessWidget {
  const RentalSummaryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.photo,
    required this.carName,
    required this.rating,
    required this.reviewsLabel,
    required this.rows,
    required this.promoCode,
    required this.total,
  });

  final String title;
  final String subtitle;

  /// Foto do carro; fica com a altura [AppSizes.rentalSummaryPhotoHeight] e
  /// a largura proporcional.
  final ImageProvider photo;
  final String carName;
  final int rating;

  /// Ex.: "440+ Reviewer".
  final String reviewsLabel;

  /// Linhas de preço (`PriceRow`): Subtotal, Tax...
  final List<Widget> rows;

  /// Normalmente um `AppPromoCodeField`.
  final Widget promoCode;

  /// Normalmente um `PriceRow.total`.
  final Widget total;

  static final nameStyle = AppTextStyles.h3.bold.copyWith(
    color: AppColors.textPrimary,
  );
  static final reviewsStyle = AppTextStyles.bodySmall.medium.copyWith(
    color: AppColors.textMuted,
  );

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: title, subtitle: subtitle),
          const SizedBox(height: AppSizes.rentalSummaryHeaderGap),
          Row(
            children: [
              ClipRRect(
                borderRadius: AppRadius.cardAll,
                child: Image(
                  image: photo,
                  height: AppSizes.rentalSummaryPhotoHeight,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: AppSizes.rentalSummaryPhotoGap),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(carName, style: nameStyle),
                    const SizedBox(height: AppSizes.rentalSummaryNameGap),
                    Wrap(
                      spacing: AppSizes.carDetailRatingGap,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        StarRating(rating: rating),
                        Text(reviewsLabel, style: reviewsStyle),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.rentalSummaryDividerGap),
          const AppDivider(),
          const SizedBox(height: AppSizes.rentalSummaryDividerGap),
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSizes.rentalSummaryRowGap),
            rows[i],
          ],
          const SizedBox(height: AppSizes.rentalSummaryPromoGap),
          promoCode,
          const SizedBox(height: AppSizes.rentalSummaryTotalGap),
          total,
        ],
      ),
    );
  }
}

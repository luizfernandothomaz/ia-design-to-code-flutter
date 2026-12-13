import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_card/app_card.dart';
import '../app_divider/app_divider.dart';
import '../card_title_bar/card_title_bar.dart';

/// Card "Details Rental" da Dashboard: título, mapa, carro (foto, nome, tipo
/// e código), grupos de retirada/devolução e total.
class RentalDetailsCard extends StatelessWidget {
  const RentalDetailsCard({
    super.key,
    required this.title,
    required this.map,
    required this.photo,
    required this.carName,
    required this.carType,
    required this.code,
    required this.groups,
    required this.total,
    this.expand = false,
  });

  final String title;
  final ImageProvider map;
  final ImageProvider photo;
  final String carName;
  final String carType;

  /// Ex.: "#9761".
  final String code;

  /// Normalmente Pick-Up e Drop-Off (radio + [InlineSelectRow]).
  final List<Widget> groups;

  /// Normalmente um `PriceRow.total`.
  final Widget total;

  /// true: ocupa a altura recebida e empurra o total para a base (Dashboard,
  /// cards até o fim da tela). Precisa de altura limitada.
  final bool expand;

  static final nameStyle = AppTextStyles.h4.bold.copyWith(
    color: AppColors.textPrimary,
  );
  static final secondaryStyle = AppTextStyles.bodySmall.medium.copyWith(
    color: AppColors.textMuted,
  );

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitleBar(title: title),
          const SizedBox(height: AppSizes.rentalDetailsTitleGap),
          ClipRRect(
            borderRadius: AppRadius.cardAll,
            child: Image(
              image: map,
              height: AppSizes.rentalDetailsMapHeight,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: AppSizes.rentalDetailsMapGap),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: AppRadius.cardAll,
                child: Image(
                  image: photo,
                  height: AppSizes.rentalDetailsPhotoHeight,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: AppSizes.rentalDetailsPhotoGap),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(carName, style: nameStyle),
                    const SizedBox(height: AppSizes.rentalDetailsNameGap),
                    Text(carType, style: secondaryStyle),
                  ],
                ),
              ),
              Text(code, style: secondaryStyle),
            ],
          ),
          const SizedBox(height: AppSizes.rentalDetailsCarGap),
          for (var i = 0; i < groups.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSizes.rentalDetailsGroupGap),
            groups[i],
          ],
          const SizedBox(height: AppSizes.rentalDetailsDividerGap),
          if (expand) const Spacer(),
          const AppDivider(),
          const SizedBox(height: AppSizes.rentalDetailsDividerGap),
          total,
        ],
      ),
    );
  }
}

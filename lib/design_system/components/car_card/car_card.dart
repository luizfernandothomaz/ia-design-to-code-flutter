import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_button/app_button.dart';
import '../app_card/app_card.dart';
import '../car_spec_item/car_spec_item.dart';
import '../favorite_button/favorite_button.dart';
import '../price_tag/price_tag.dart';

export '../app_density.dart';
export '../app_icon/app_icon.dart';

/// Uma spec do carro (ícone + texto). Os ícones vêm da tela.
class CarSpec {
  const CarSpec(this.icon, this.label);

  final AppIcons icon;
  final String label;
}

enum CarCardLayout {
  /// Nome, imagem, specs em linha, preço e botão (web e carrossel mobile).
  vertical,

  /// Imagem à esquerda e specs empilhadas à direita (lista mobile).
  horizontal,
}

/// Card de carro do catálogo. Altura fixa medida no design; a largura vem
/// de quem usa (grid ou lista). A imagem ocupa o espaço que sobra.
class CarCard extends StatelessWidget {
  const CarCard({
    super.key,
    required this.name,
    required this.type,
    required this.image,
    required this.specs,
    required this.price,
    required this.period,
    this.oldPrice,
    required this.isFavorite,
    required this.onFavoriteChanged,
    required this.actionLabel,
    required this.onAction,
    this.density = AppDensity.regular,
  }) : layout = CarCardLayout.vertical;

  /// Só existe no mobile, então é sempre `compact`.
  const CarCard.horizontal({
    super.key,
    required this.name,
    required this.type,
    required this.image,
    required this.specs,
    required this.price,
    required this.period,
    this.oldPrice,
    required this.isFavorite,
    required this.onFavoriteChanged,
    required this.actionLabel,
    required this.onAction,
  }) : layout = CarCardLayout.horizontal,
       density = AppDensity.compact;

  final String name;
  final String type;

  /// Foto do carro, já dimensionada; fica centralizada na área livre.
  final Widget image;
  final List<CarSpec> specs;
  final String price;
  final String period;
  final String? oldPrice;
  final bool isFavorite;
  final ValueChanged<bool>? onFavoriteChanged;
  final String actionLabel;
  final VoidCallback? onAction;
  final AppDensity density;
  final CarCardLayout layout;

  double get height => switch ((layout, density)) {
    (CarCardLayout.horizontal, _) => AppSizes.carCardHeightHorizontal,
    (_, AppDensity.regular) => AppSizes.carCardHeight,
    (_, AppDensity.compact) => AppSizes.carCardHeightCompact,
  };

  TextStyle get nameStyle => switch (density) {
    AppDensity.regular => AppTextStyles.h5.bold,
    AppDensity.compact => AppTextStyles.body.bold,
  }.copyWith(color: AppColors.textPrimary);

  TextStyle get typeStyle => switch (density) {
    AppDensity.regular => AppTextStyles.bodySmall.bold,
    AppDensity.compact => AppTextStyles.caption.bold,
  }.copyWith(color: AppColors.textSecondary);

  AppButtonSize get buttonSize => switch (density) {
    AppDensity.regular => AppButtonSize.card,
    AppDensity.compact => AppButtonSize.medium,
  };

  @override
  Widget build(BuildContext context) {
    final header = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: nameStyle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                type,
                style: typeStyle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        FavoriteButton(
          isFavorite: isFavorite,
          onChanged: onFavoriteChanged,
          density: density,
        ),
      ],
    );

    final specItems = [
      for (final spec in specs)
        CarSpecItem(icon: spec.icon, label: spec.label, density: density),
    ];

    // O rodapé tem a altura do botão; com preço antigo, as duas linhas de
    // texto passam alguns pt dessa altura e ficam centralizadas (como no design).
    final footer = SizedBox(
      height: buttonSize.height,
      child: Row(
        children: [
          Expanded(
            child: OverflowBox(
              alignment: Alignment.centerLeft,
              maxHeight: double.infinity,
              child: PriceTag(
                price: price,
                period: period,
                oldPrice: oldPrice,
                density: density,
              ),
            ),
          ),
          AppButton(label: actionLabel, onPressed: onAction, size: buttonSize),
        ],
      ),
    );

    final body = switch (layout) {
      CarCardLayout.vertical => [
        header,
        Expanded(child: Center(child: image)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: specItems,
        ),
      ],
      CarCardLayout.horizontal => [
        header,
        const SizedBox(height: AppSizes.carCardHeaderGapHorizontal),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Center(child: image)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < specItems.length; i++) ...[
                    if (i > 0) const SizedBox(height: AppSizes.carSpecStackGap),
                    specItems[i],
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    };

    return AppCard(
      density: density,
      height: height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...body,
          const SizedBox(height: AppSizes.carCardFooterGap),
          footer,
        ],
      ),
    );
  }
}

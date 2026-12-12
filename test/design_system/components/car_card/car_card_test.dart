import 'package:design_to_code/design_system/components/app_button/app_button.dart';
import 'package:design_to_code/design_system/components/car_card/car_card.dart';
import 'package:design_to_code/design_system/components/car_spec_item/car_spec_item.dart';
import 'package:design_to_code/design_system/components/favorite_button/favorite_button.dart';
import 'package:design_to_code/design_system/components/price_tag/price_tag.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

const _specs = [
  CarSpec(AppIcons.gasStationBold, '90L'),
  CarSpec(AppIcons.setting2Bold, 'Manual'),
  CarSpec(AppIcons.profile2UserBold, '2 People'),
];

CarCard _card({
  AppDensity density = AppDensity.regular,
  bool horizontal = false,
  bool isFavorite = false,
  ValueChanged<bool>? onFavoriteChanged,
  VoidCallback? onAction,
  String? oldPrice,
}) {
  const image = SizedBox(width: 160, height: 48);
  return horizontal
      ? CarCard.horizontal(
          name: 'Koenigsegg',
          type: 'Sport',
          image: image,
          specs: _specs,
          price: r'$99.00',
          period: 'day',
          oldPrice: oldPrice,
          isFavorite: isFavorite,
          onFavoriteChanged: onFavoriteChanged,
          actionLabel: 'Rental Now',
          onAction: onAction,
        )
      : CarCard(
          name: 'Koenigsegg',
          type: 'Sport',
          image: image,
          specs: _specs,
          price: r'$99.00',
          period: 'day',
          oldPrice: oldPrice,
          isFavorite: isFavorite,
          onFavoriteChanged: onFavoriteChanged,
          actionLabel: 'Rent Now',
          onAction: onAction,
          density: density,
        );
}

void main() {
  testWidgets('altura fixa por layout e densidade', (tester) async {
    await tester.pumpWidget(wrap(_card()));
    expect(tester.getSize(find.byType(CarCard)).height, AppSizes.carCardHeight);

    await tester.pumpWidget(wrap(_card(density: AppDensity.compact)));
    expect(
      tester.getSize(find.byType(CarCard)).height,
      AppSizes.carCardHeightCompact,
    );

    await tester.pumpWidget(wrap(_card(horizontal: true)));
    expect(
      tester.getSize(find.byType(CarCard)).height,
      AppSizes.carCardHeightHorizontal,
    );
  });

  testWidgets('regular: nome h5 bold, tipo bodySmall, botão card', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_card()));
    final nome = tester.widget<Text>(find.text('Koenigsegg')).style!;
    expect(nome.fontSize, AppTextStyles.h5.fontSize);
    expect(nome.fontWeight, AppFontWeights.bold);
    expect(nome.color, AppColors.textPrimary);
    final tipo = tester.widget<Text>(find.text('Sport')).style!;
    expect(tipo.fontSize, AppTextStyles.bodySmall.fontSize);
    expect(tipo.color, AppColors.textSecondary);
    expect(
      tester.widget<AppButton>(find.byType(AppButton)).size,
      AppButtonSize.card,
    );
    expect(
      tester
          .widgetList<CarSpecItem>(find.byType(CarSpecItem))
          .map((e) => e.density),
      everyElement(AppDensity.regular),
    );
  });

  testWidgets('compact: nome body, botão medium, filhos compact', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_card(density: AppDensity.compact)));
    expect(
      tester.widget<Text>(find.text('Koenigsegg')).style!.fontSize,
      AppTextStyles.body.fontSize,
    );
    expect(
      tester.widget<AppButton>(find.byType(AppButton)).size,
      AppButtonSize.medium,
    );
    expect(
      tester.widget<FavoriteButton>(find.byType(FavoriteButton)).density,
      AppDensity.compact,
    );
    expect(
      tester.widget<PriceTag>(find.byType(PriceTag)).density,
      AppDensity.compact,
    );
  });

  testWidgets('vertical: specs na mesma linha, ocupando a largura', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_card()));
    final specs = find.byType(CarSpecItem);
    final ys = [for (var i = 0; i < 3; i++) tester.getTopLeft(specs.at(i)).dy];
    expect(ys.toSet(), hasLength(1));
    final card = tester.getRect(find.byType(CarCard));
    expect(tester.getTopLeft(specs.first).dx - card.left, AppSizes.cardPadding);
    expect(
      card.right - tester.getTopRight(specs.last).dx,
      AppSizes.cardPadding,
    );
  });

  testWidgets('horizontal: specs empilhadas à direita com gap sm', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_card(horizontal: true)));
    final specs = find.byType(CarSpecItem);
    final a = tester.getRect(specs.at(0));
    final b = tester.getRect(specs.at(1));
    expect(a.left, b.left);
    expect(b.top - a.bottom, AppSizes.carSpecStackGap);
    final card = tester.getRect(find.byType(CarCard));
    expect(a.left, greaterThan(card.center.dx));
  });

  testWidgets('botão e preço ficam no rodapé, gap xl abaixo do conteúdo', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_card(oldPrice: r'$100.00')));
    final card = tester.getRect(find.byType(CarCard));
    final botao = tester.getRect(find.byType(AppButton));
    expect(card.bottom - botao.bottom, AppSizes.cardPadding);
    expect(card.right - botao.right, AppSizes.cardPadding);
    final specs = tester.getRect(find.byType(CarSpecItem).first);
    expect(botao.top - specs.bottom, AppSizes.carCardFooterGap);
    // Preço com preço antigo fica centralizado na altura do botão.
    final preco = tester.getRect(find.byType(PriceTag));
    expect(preco.center.dy, moreOrLessEquals(botao.center.dy, epsilon: 0.01));
    expect(find.text(r'$100.00'), findsOneWidget);
  });

  testWidgets('favorito e ação chamam os callbacks', (tester) async {
    bool? favorito;
    var acoes = 0;
    await tester.pumpWidget(
      wrap(
        _card(onFavoriteChanged: (v) => favorito = v, onAction: () => acoes++),
      ),
    );
    await tester.tap(find.byType(FavoriteButton));
    expect(favorito, isTrue);
    await tester.tap(find.text('Rent Now'));
    expect(acoes, 1);
  });
}

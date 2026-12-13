import 'package:design_to_code/design_system/components/app_button/app_button.dart';
import 'package:design_to_code/design_system/components/car_detail_panel/car_detail_panel.dart';
import 'package:design_to_code/design_system/components/favorite_button/favorite_button.dart';
import 'package:design_to_code/design_system/components/price_tag/price_tag.dart';
import 'package:design_to_code/design_system/components/star_rating/star_rating.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _painel({
  double? height,
  ValueChanged<bool>? onFavorite,
  VoidCallback? onAction,
}) => MaterialApp(
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: 492,
        height: height,
        child: CarDetailPanel(
          name: 'Nissan GT - R',
          rating: 4,
          reviewsLabel: '440+ Reviewer',
          description: 'NISMO has become the embodiment of Nissan\'s.',
          specs: const [
            CarDetailSpec('Type Car', 'Sport'),
            CarDetailSpec('Capacity', '2 Person'),
            CarDetailSpec('Steering', 'Manual'),
            CarDetailSpec('Gasoline', '70L'),
          ],
          price: r'$80.00',
          oldPrice: r'$100.00',
          period: 'days',
          isFavorite: true,
          onFavoriteChanged: onFavorite ?? (_) {},
          actionLabel: 'Rent Now',
          onAction: onAction ?? () {},
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('estilos: nome h3 bold, descrição h5 textMuted, specs', (
    tester,
  ) async {
    await tester.pumpWidget(_painel());
    final nome = tester.widget<Text>(find.text('Nissan GT - R')).style!;
    expect(nome.fontSize, AppTextStyles.h3.fontSize);
    expect(nome.fontWeight, AppFontWeights.bold);
    final desc = tester.widget<Text>(find.textContaining('NISMO')).style!;
    expect(desc.fontSize, AppTextStyles.h5.fontSize);
    expect(desc.color, AppColors.textMuted);
    expect(
      tester.widget<Text>(find.text('Type Car')).style!.color,
      AppColors.textSecondary,
    );
    expect(
      tester.widget<Text>(find.text('Sport')).style!.color,
      AppColors.textMuted,
    );
    expect(tester.widget<StarRating>(find.byType(StarRating)).rating, 4);
    expect(tester.widget<PriceTag>(find.byType(PriceTag)).large, isTrue);
    expect(
      tester.widget<AppButton>(find.byType(AppButton)).size,
      AppButtonSize.large,
    );
  });

  testWidgets('specs em 2 colunas: rótulo à esquerda, valor à direita', (
    tester,
  ) async {
    await tester.pumpWidget(_painel());
    double y(String t) => tester.getTopLeft(find.text(t)).dy;
    expect(y('Type Car'), y('Capacity'));
    expect(y('Steering'), greaterThan(y('Type Car')));
    final painel = tester.getRect(find.byType(CarDetailPanel));
    expect(
      painel.right - tester.getTopRight(find.text('2 Person')).dx,
      AppSizes.carDetailPadding,
    );
    expect(
      tester.getTopLeft(find.text('Capacity')).dx -
          tester.getTopRight(find.text('Sport')).dx,
      AppSizes.carDetailSpecColumnGap,
    );
  });

  testWidgets('com altura dada, preço e botão ficam no fim', (tester) async {
    await tester.pumpWidget(_painel(height: 508));
    final painel = tester.getRect(find.byType(CarDetailPanel));
    expect(painel.height, 508);
    expect(
      painel.bottom - tester.getRect(find.byType(AppButton)).bottom,
      AppSizes.carDetailPadding,
    );
  });

  testWidgets('favoritar e alugar', (tester) async {
    bool? favorito;
    var alugou = 0;
    await tester.pumpWidget(
      _painel(onFavorite: (v) => favorito = v, onAction: () => alugou++),
    );
    await tester.tap(find.byType(FavoriteButton));
    expect(favorito, isFalse);
    await tester.tap(find.text('Rent Now'));
    expect(alugou, 1);
  });
}

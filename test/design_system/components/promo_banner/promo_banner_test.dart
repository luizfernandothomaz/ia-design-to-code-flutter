import 'package:design_to_code/design_system/components/app_button/app_button.dart';
import 'package:design_to_code/design_system/components/promo_banner/promo_banner.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

PromoBanner _banner({
  PromoBannerTone tone = PromoBannerTone.info,
  VoidCallback? onAction,
}) => PromoBanner(
  title: 'The Best Platform\nfor Car Rental',
  text: 'Ease of doing a car rental safely and\nreliably.',
  actionLabel: 'Rental Car',
  onAction: onAction ?? () {},
  image: const SizedBox(key: Key('car'), width: 200, height: 80),
  tone: tone,
);

BoxDecoration _fundo(WidgetTester tester) =>
    tester
            .widget<Container>(
              find
                  .descendant(
                    of: find.byType(PromoBanner),
                    matching: find.byType(Container),
                  )
                  .first,
            )
            .decoration!
        as BoxDecoration;

void main() {
  testWidgets(
    'info: fundo info e botão primary; primary: fundo primary e botão info',
    (tester) async {
      await tester.pumpWidget(wrap(_banner()));
      expect(_fundo(tester).color, AppColors.info);
      expect(_fundo(tester).borderRadius, AppRadius.cardAll);
      expect(
        tester.widget<AppButton>(find.byType(AppButton)).variant,
        AppButtonVariant.primary,
      );

      await tester.pumpWidget(wrap(_banner(tone: PromoBannerTone.primary)));
      expect(_fundo(tester).color, AppColors.primary);
      expect(
        tester.widget<AppButton>(find.byType(AppButton)).variant,
        AppButtonVariant.info,
      );
    },
  );

  testWidgets('título h3 semibold e texto body medium em branco', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_banner()));
    final titulo = tester
        .widget<Text>(find.text('The Best Platform\nfor Car Rental'))
        .style!;
    expect(titulo.fontSize, AppTextStyles.h3.fontSize);
    expect(titulo.fontWeight, AppFontWeights.semibold);
    expect(titulo.color, AppColors.onPrimary);
    final texto = tester
        .widget<Text>(find.textContaining('Ease of doing'))
        .style!;
    expect(texto.fontSize, AppTextStyles.body.fontSize);
    expect(texto.color, AppColors.onPrimary);
  });

  testWidgets('botão card no tamanho do texto, imagem centralizada embaixo', (
    tester,
  ) async {
    var acoes = 0;
    await tester.pumpWidget(wrap(_banner(onAction: () => acoes++)));
    final botao = tester.widget<AppButton>(find.byType(AppButton));
    expect(botao.size, AppButtonSize.card);
    expect(
      tester.getSize(find.byType(AppButton)).width,
      lessThan(tester.getSize(find.byType(PromoBanner)).width / 2),
    );
    await tester.tap(find.text('Rental Car'));
    expect(acoes, 1);
    final banner = tester.getRect(find.byType(PromoBanner));
    final car = tester.getRect(find.byKey(const Key('car')));
    expect(car.center.dx, banner.center.dx);
    expect(banner.bottom - car.bottom, AppSizes.bannerPadding);
  });

  testWidgets('sem actionLabel: sem botão', (tester) async {
    await tester.pumpWidget(
      wrap(
        const PromoBanner(
          title: 'Sports car',
          text: 'Safety and comfort',
          image: SizedBox(width: 100, height: 40),
        ),
      ),
    );
    expect(find.byType(AppButton), findsNothing);
  });

  testWidgets('expand: ocupa a altura do pai com a foto embaixo', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const SizedBox(
          height: 360,
          child: PromoBanner(
            title: 'Sports car',
            text: 'Safety and comfort',
            image: SizedBox(key: Key('car'), width: 100, height: 40),
            expand: true,
          ),
        ),
      ),
    );
    final banner = tester.getRect(find.byType(PromoBanner));
    expect(banner.height, 360);
    expect(
      banner.bottom - tester.getRect(find.byKey(const Key('car'))).bottom,
      AppSizes.bannerPadding,
    );
  });
}

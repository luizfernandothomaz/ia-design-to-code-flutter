import 'package:design_to_code/design_system/components/app_divider/app_divider.dart';
import 'package:design_to_code/design_system/components/card_title_bar/card_title_bar.dart';
import 'package:design_to_code/design_system/components/rental_details_card/rental_details_card.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_images.dart';

const _g1 = Key('g1');
const _g2 = Key('g2');
const _total = Key('total');

Widget _card({bool expand = false}) => MaterialApp(
  home: Scaffold(
    body: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: 534,
        height: expand ? 1200 : null,
        child: RentalDetailsCard(
          title: 'Details Rental',
          map: mockDashboardMap,
          photo: mockDashboardCar,
          carName: 'Nissan GT - R',
          carType: 'Sport Car',
          code: '#9761',
          expand: expand,
          groups: const [
            SizedBox(key: _g1, height: 60),
            SizedBox(key: _g2, height: 60),
          ],
          total: const SizedBox(key: _total, height: 40),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('título, mapa, carro, grupos e total na ordem', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(800, 1400);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_card());
    expect(find.byType(CardTitleBar), findsOneWidget);
    expect(find.text('Nissan GT - R'), findsOneWidget);
    expect(find.text('Sport Car'), findsOneWidget);
    expect(find.text('#9761'), findsOneWidget);
    final imagens = find.byType(Image);
    expect(
      tester.getSize(imagens.at(0)).height,
      AppSizes.rentalDetailsMapHeight,
    );
    expect(
      tester.getSize(imagens.at(1)).height,
      AppSizes.rentalDetailsPhotoHeight,
    );
    expect(
      tester.getTopLeft(find.byKey(_g2)).dy -
          tester.getBottomLeft(find.byKey(_g1)).dy,
      AppSizes.rentalDetailsGroupGap,
    );
    expect(
      tester.getTopLeft(find.byKey(_total)).dy -
          tester.getBottomLeft(find.byType(AppDivider)).dy,
      AppSizes.rentalDetailsDividerGap,
    );
  });

  testWidgets('expand: total encostado na base do card', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(800, 1400);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(_card(expand: true));
    final card = tester.getRect(find.byType(RentalDetailsCard));
    expect(card.height, 1200);
    expect(
      card.bottom - tester.getBottomLeft(find.byKey(_total)).dy,
      AppSizes.cardPadding,
    );
  });
}

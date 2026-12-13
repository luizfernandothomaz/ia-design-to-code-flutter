import 'package:design_to_code/design_system/components/app_divider/app_divider.dart';
import 'package:design_to_code/design_system/components/price_row/price_row.dart';
import 'package:design_to_code/design_system/components/rental_summary_card/rental_summary_card.dart';
import 'package:design_to_code/design_system/components/star_rating/star_rating.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_images.dart';

const _promo = Key('promo');
const _total = Key('total');

Widget _card() => MaterialApp(
  home: Scaffold(
    body: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: 492,
        child: RentalSummaryCard(
          title: 'Rental Summary',
          subtitle: 'Prices may change.',
          photo: mockPaymentCar,
          carName: 'Nissan GT - R',
          rating: 4,
          reviewsLabel: '440+ Reviewer',
          rows: const [
            PriceRow(label: 'Subtotal', value: r'$80.00'),
            PriceRow(label: 'Tax', value: r'$0'),
          ],
          promoCode: const SizedBox(key: _promo, height: 56),
          total: const SizedBox(key: _total, height: 40),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('mostra cabeçalho, carro, avaliação, linhas e total', (
    tester,
  ) async {
    await tester.pumpWidget(_card());
    expect(find.text('Rental Summary'), findsOneWidget);
    expect(find.text('Nissan GT - R'), findsOneWidget);
    expect(find.text('440+ Reviewer'), findsOneWidget);
    expect(tester.widget<StarRating>(find.byType(StarRating)).rating, 4);
    expect(find.byType(PriceRow), findsNWidgets(2));
    expect(find.byType(AppDivider), findsOneWidget);
    expect(find.byKey(_promo), findsOneWidget);
    expect(find.byKey(_total), findsOneWidget);
  });

  testWidgets('foto na altura rentalSummaryPhotoHeight', (tester) async {
    await tester.pumpWidget(_card());
    expect(
      tester.getSize(find.byType(Image)).height,
      AppSizes.rentalSummaryPhotoHeight,
    );
  });

  testWidgets('espaços: linhas a rowGap, cupom e total a promo/totalGap', (
    tester,
  ) async {
    await tester.pumpWidget(_card());
    final rows = find.byType(PriceRow);
    expect(
      tester.getTopLeft(rows.at(1)).dy - tester.getBottomLeft(rows.at(0)).dy,
      AppSizes.rentalSummaryRowGap,
    );
    expect(
      tester.getTopLeft(find.byKey(_promo)).dy -
          tester.getBottomLeft(rows.at(1)).dy,
      AppSizes.rentalSummaryPromoGap,
    );
    expect(
      tester.getTopLeft(find.byKey(_total)).dy -
          tester.getBottomLeft(find.byKey(_promo)).dy,
      AppSizes.rentalSummaryTotalGap,
    );
  });
}

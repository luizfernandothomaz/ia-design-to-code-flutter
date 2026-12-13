import 'package:design_to_code/design_system/components/transaction_item/transaction_item.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('foto, nome, tipo, data e preço; padding vertical', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 476,
              child: TransactionItem(
                photo: mockTransaction1,
                name: 'Nissan GT - R',
                type: 'Sport Car',
                date: '20 July',
                price: r'$80.00',
              ),
            ),
          ),
        ),
      ),
    );
    for (final t in ['Nissan GT - R', 'Sport Car', '20 July', r'$80.00']) {
      expect(find.text(t), findsOneWidget);
    }
    expect(
      tester.getSize(find.byType(Image)).width,
      AppSizes.transactionPhotoWidth,
    );
    expect(
      tester.getTopLeft(find.text('Nissan GT - R')).dx,
      AppSizes.transactionPhotoWidth + AppSizes.transactionPhotoGap,
    );
    expect(tester.getTopRight(find.text(r'$80.00')).dx, 476);
    expect(
      tester.getTopLeft(find.text('Nissan GT - R')).dy,
      AppSizes.transactionPaddingVertical,
    );
  });
}

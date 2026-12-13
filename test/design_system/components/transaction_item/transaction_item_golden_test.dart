@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/transaction_item/transaction_item.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('transaction_item', (tester) async {
    await tester.runAsync(
      () => precacheImage(mockTransaction1, tester.binding.rootElement!),
    );
    await expectGolden(
      tester,
      name: 'transaction_item',
      width: 520,
      const TransactionItem(
        photo: mockTransaction1,
        name: 'Nissan GT - R',
        type: 'Sport Car',
        date: '20 July',
        price: r'$80.00',
      ),
    );
  });
}

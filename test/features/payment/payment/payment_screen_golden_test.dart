@Tags(['golden'])
library;

import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/features/payment/payment/payment_mock.dart';
import 'package:design_to_code/features/payment/payment/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Frame do Figma: 1440 de largura (PNG 2x: 2880 × 5688).
const _frame = Size(1440, 2844);

void main() {
  testWidgets('payment', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = _frame;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: PaymentScreen(data: paymentMock),
      ),
    );
    // Imagens mock e ícones carregam do asset bundle de forma assíncrona.
    await tester.runAsync(() async {
      final context = tester.element(find.byType(PaymentScreen));
      await Future.wait([
        precacheImage(paymentMock.avatar, context),
        precacheImage(paymentMock.carPhoto, context),
        for (final m in paymentMock.methods) precacheImage(m.logo, context),
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(PaymentScreen),
      matchesGoldenFile('goldens/payment.png'),
    );
  });
}

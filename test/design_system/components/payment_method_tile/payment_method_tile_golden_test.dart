@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/app_text_field/app_text_field.dart';
import 'package:design_to_code/design_system/components/payment_method_tile/payment_method_tile.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

// Logos das marcas ficam com a tela; aqui um ícone no lugar.
const _logo = AppIcon(AppIcons.emptyWalletChangeLinear, color: AppColors.primary);

Widget _dadosCartao(AppFieldSize size) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: 'Card Number',
          hint: 'Card number',
          size: size,
          background: AppFieldBackground.surface,
        ),
        const SizedBox(height: AppSpacing.xl),
        AppTextField(
          label: 'Card Holder',
          hint: 'Card holder',
          size: size,
          background: AppFieldBackground.surface,
        ),
      ],
    );

void main() {
  testWidgets('payment_method_tile', (tester) async {
    await expectGolden(
      tester,
      name: 'payment_method_tile',
      width: 420,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PaymentMethodTile(
            label: 'Credit Card',
            selected: true,
            onSelected: () {},
            trailing: _logo,
            child: _dadosCartao(AppFieldSize.regular),
          ),
          const SizedBox(height: AppSpacing.xl),
          PaymentMethodTile(
            label: 'PayPal',
            selected: false,
            onSelected: () {},
            trailing: _logo,
          ),
        ],
      ),
    );
  });

  testWidgets('payment_method_tile_compact', (tester) async {
    await expectGolden(
      tester,
      name: 'payment_method_tile_compact',
      width: 327 + 2 * AppSpacing.xl,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PaymentMethodTile(
            label: 'Credit Card',
            selected: true,
            onSelected: () {},
            trailing: _logo,
            density: AppDensity.compact,
            child: _dadosCartao(AppFieldSize.compact),
          ),
          const SizedBox(height: AppSpacing.lg),
          PaymentMethodTile(
            label: 'Bitcoin',
            selected: false,
            onSelected: () {},
            trailing: _logo,
            density: AppDensity.compact,
          ),
        ],
      ),
    );
  });
}

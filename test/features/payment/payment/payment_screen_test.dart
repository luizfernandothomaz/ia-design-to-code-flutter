import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/components/app_button/app_button.dart';
import 'package:design_to_code/design_system/components/app_checkbox/app_checkbox.dart';
import 'package:design_to_code/design_system/components/app_footer/app_footer.dart';
import 'package:design_to_code/design_system/components/app_note/app_note.dart';
import 'package:design_to_code/design_system/components/app_search_field/app_search_field.dart';
import 'package:design_to_code/design_system/components/app_select_field/app_select_field.dart';
import 'package:design_to_code/design_system/components/app_text_field/app_text_field.dart';
import 'package:design_to_code/design_system/components/app_top_bar/app_top_bar.dart';
import 'package:design_to_code/design_system/components/form_section/form_section.dart';
import 'package:design_to_code/design_system/components/payment_method_tile/payment_method_tile.dart';
import 'package:design_to_code/design_system/components/rental_summary_card/rental_summary_card.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:design_to_code/features/payment/payment/payment_mock.dart';
import 'package:design_to_code/features/payment/payment/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _abrir(WidgetTester tester) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(1440, 2844);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: PaymentScreen(data: paymentMock),
    ),
  );
}

Finder _section(String id) => find.byKey(Key('payment-section-$id'));

void main() {
  testWidgets('blocos da Payment na ordem da imagem', (tester) async {
    await _abrir(tester);
    expect(find.byType(AppTopBar), findsOneWidget);
    expect(find.byType(AppSearchField), findsNothing);
    expect(find.byType(FormSection), findsNWidgets(4));
    expect(find.byType(RentalSummaryCard), findsOneWidget);
    expect(find.byType(AppFooter), findsOneWidget);

    double y(Finder f) => tester.getTopLeft(f).dy;
    final ids = ['billing', 'rental', 'payment', 'confirmation'];
    for (var i = 1; i < ids.length; i++) {
      expect(
        y(_section(ids[i])) - tester.getBottomLeft(_section(ids[i - 1])).dy,
        AppSizes.paymentSectionGap,
      );
    }
    expect(y(find.byType(RentalSummaryCard)), y(_section('billing')));
  });

  testWidgets('colunas: formulário 7 e resumo 4, a paymentColumnGap', (
    tester,
  ) async {
    await _abrir(tester);
    final form = tester.getRect(_section('billing'));
    final resumo = tester.getRect(find.byType(RentalSummaryCard));
    expect(form.left, AppSizes.paymentMargin);
    expect(1440 - resumo.right, AppSizes.paymentMargin);
    expect(resumo.left - form.right, AppSizes.paymentColumnGap);
    expect(
      form.width / resumo.width,
      closeTo(AppSizes.paymentMainFlex / AppSizes.paymentSummaryFlex, 0.01),
    );
  });

  testWidgets('campos: 4 de billing, 6 selects de aluguel, 4 do cartão', (
    tester,
  ) async {
    await _abrir(tester);
    expect(
      find.descendant(
        of: _section('billing'),
        matching: find.byType(AppTextField),
      ),
      findsNWidgets(4),
    );
    expect(find.byType(AppSelectField), findsNWidgets(6));
    expect(
      find.descendant(
        of: find.byKey(const Key('payment-method-creditCard')),
        matching: find.byType(AppTextField),
      ),
      findsNWidgets(4),
    );
  });

  testWidgets('escolher PayPal fecha os dados do cartão', (tester) async {
    await _abrir(tester);
    PaymentMethodTile tile(String id) =>
        tester.widget(find.byKey(Key('payment-method-$id')));
    expect(tile('creditCard').selected, isTrue);

    await tester.ensureVisible(find.text('PayPal'));
    await tester.tap(find.text('PayPal'));
    await tester.pump();
    expect(tile('payPal').selected, isTrue);
    expect(tile('creditCard').selected, isFalse);
    expect(find.text('Card Number'), findsNothing);
  });

  testWidgets('aceitar os termos marca o checkbox', (tester) async {
    await _abrir(tester);
    final key = const Key('payment-agreement-1');
    expect(tester.widget<AppCheckboxTile>(find.byKey(key)).value, isFalse);
    await tester.ensureVisible(find.byKey(key));
    await tester.tap(find.byKey(key));
    await tester.pump();
    expect(tester.widget<AppCheckboxTile>(find.byKey(key)).value, isTrue);
  });

  testWidgets('confirmação: botão Rent Now e nota de segurança', (
    tester,
  ) async {
    await _abrir(tester);
    final botao = find.byKey(const Key('payment-rent'));
    expect(tester.widget<AppButton>(botao).label, 'Rent Now');
    expect(find.byType(AppNote), findsOneWidget);
    expect(
      tester.getTopLeft(find.byType(AppNote)).dy -
          tester.getBottomLeft(botao).dy,
      AppSizes.paymentButtonGap,
    );
  });
}

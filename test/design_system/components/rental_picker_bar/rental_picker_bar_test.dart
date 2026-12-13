import 'package:design_to_code/design_system/components/app_button/app_button.dart';
import 'package:design_to_code/design_system/components/rental_picker_bar/rental_picker_bar.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _bar(RentalPickerBarLayout layout, {VoidCallback? onSwap}) =>
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 1016,
            child: RentalPickerBar(
              layout: layout,
              pickUp: const SizedBox(key: Key('a'), height: 132),
              dropOff: const SizedBox(key: Key('b'), height: 132),
              swapKey: const Key('swap'),
              onSwap: onSwap ?? () {},
            ),
          ),
        ),
      ),
    );

void main() {
  testWidgets('spaced: botão com huge de cada lado', (tester) async {
    await tester.pumpWidget(_bar(RentalPickerBarLayout.spaced));
    final a = tester.getRect(find.byKey(const Key('a')));
    final b = tester.getRect(find.byKey(const Key('b')));
    final swap = tester.getRect(find.byKey(const Key('swap')));
    expect(swap.left - a.right, AppSizes.pickerSwapGap);
    expect(b.left - swap.right, AppSizes.pickerSwapGap);
    expect(a.width, b.width);
  });

  testWidgets('overlap: painéis a xxxl e botão centralizado por cima', (
    tester,
  ) async {
    await tester.pumpWidget(_bar(RentalPickerBarLayout.overlap));
    final a = tester.getRect(find.byKey(const Key('a')));
    final b = tester.getRect(find.byKey(const Key('b')));
    final swap = tester.getRect(find.byKey(const Key('swap')));
    expect(b.left - a.right, AppSizes.pickerOverlapGap);
    expect(swap.center.dx, (a.right + b.left) / 2);
    expect(swap.center.dy, a.center.dy);
    expect(swap.left, lessThan(a.right));
    expect(swap.right, greaterThan(b.left));
  });

  testWidgets('botão grande de ícone; toque chama onSwap', (tester) async {
    var trocas = 0;
    await tester.pumpWidget(
      _bar(RentalPickerBarLayout.overlap, onSwap: () => trocas++),
    );
    final botao = tester.widget<AppButton>(find.byKey(const Key('swap')));
    expect(botao.size, AppButtonSize.large);
    await tester.tap(find.byKey(const Key('swap')));
    expect(trocas, 1);
  });
}

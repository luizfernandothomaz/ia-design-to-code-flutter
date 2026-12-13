import 'package:design_to_code/design_system/components/card_title_bar/card_title_bar.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('título h5 bold e ação à direita', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 400,
            child: CardTitleBar(
              title: 'Recent Transaction',
              trailing: SizedBox(key: Key('acao'), width: 40, height: 10),
            ),
          ),
        ),
      ),
    );
    final style = tester.widget<Text>(find.text('Recent Transaction')).style!;
    expect(style.fontSize, AppTextStyles.h5.bold.fontSize);
    expect(style.fontWeight, AppTextStyles.h5.bold.fontWeight);
    expect(tester.getTopRight(find.byKey(const Key('acao'))).dx, 400);
    expect(
      tester.getSemantics(find.text('Recent Transaction')),
      matchesSemantics(label: 'Recent Transaction', isHeader: true),
    );
  });
}

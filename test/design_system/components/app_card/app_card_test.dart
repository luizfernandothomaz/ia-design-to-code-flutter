import 'package:design_to_code/design_system/components/app_card/app_card.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

Container _container(WidgetTester tester) => tester.widget<Container>(
  find.descendant(of: find.byType(AppCard), matching: find.byType(Container)),
);

void main() {
  testWidgets('fundo surface, raio card e padding xl', (tester) async {
    await tester.pumpWidget(wrap(const AppCard(child: Text('Conteúdo'))));
    final decoration = _container(tester).decoration! as BoxDecoration;
    expect(decoration.color, AppColors.surface);
    expect(decoration.borderRadius, AppRadius.cardAll);
    expect(
      _container(tester).padding,
      const EdgeInsets.all(AppSizes.cardPadding),
    );
  });

  testWidgets('compact usa padding md', (tester) async {
    await tester.pumpWidget(
      wrap(const AppCard(density: AppDensity.compact, child: Text('Conteúdo'))),
    );
    expect(
      _container(tester).padding,
      const EdgeInsets.all(AppSizes.cardPaddingCompact),
    );
  });

  testWidgets('respeita largura e altura', (tester) async {
    await tester.pumpWidget(
      wrap(const AppCard(width: 200, height: 120, child: SizedBox())),
    );
    expect(tester.getSize(find.byType(AppCard)), const Size(200, 120));
  });
}

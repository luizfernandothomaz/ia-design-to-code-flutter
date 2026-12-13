import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/app_search_field/app_search_field.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('pílula de 44 com borda divider, lupa e hint textMuted', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const AppSearchField(hint: 'Search something here')),
    );
    expect(
      tester.getSize(find.byType(AppSearchField)).height,
      AppSizes.searchHeight,
    );
    final box =
        tester
                .widget<Container>(
                  find
                      .descendant(
                        of: find.byType(AppSearchField),
                        matching: find.byType(Container),
                      )
                      .first,
                )
                .decoration!
            as BoxDecoration;
    expect(box.borderRadius, AppRadius.fullAll);
    expect((box.border! as Border).top.color, AppColors.divider);
    final icons = tester.widgetList<AppIcon>(find.byType(AppIcon)).toList();
    expect(icons.map((i) => i.icon), [AppIcons.searchNormalLinear]);
    final hint = tester
        .widget<TextField>(find.byType(TextField))
        .decoration!
        .hintStyle!;
    expect(hint.color, AppColors.textMuted);
    expect(hint.fontSize, AppTextStyles.bodySmall.fontSize);
  });

  testWidgets('digitar chama onChanged; filtro só aparece com onFilter', (
    tester,
  ) async {
    String? texto;
    var filtros = 0;
    await tester.pumpWidget(
      wrap(
        AppSearchField(
          hint: 'Search something here',
          onChanged: (v) => texto = v,
          onFilter: () => filtros++,
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'Nissan');
    expect(texto, 'Nissan');
    final filtro = find.byWidgetPredicate(
      (w) => w is AppIcon && w.icon == AppIcons.setting4Linear,
    );
    expect(filtro, findsOneWidget);
    await tester.tap(filtro);
    expect(filtros, 1);
  });
}

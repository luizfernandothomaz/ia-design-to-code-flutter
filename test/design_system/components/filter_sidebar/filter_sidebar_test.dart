import 'package:design_to_code/design_system/components/app_checkbox/app_checkbox.dart';
import 'package:design_to_code/design_system/components/filter_sidebar/filter_sidebar.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

FilterSidebar _sidebar({ValueChanged<bool>? onSport, bool sport = true}) =>
    FilterSidebar(
      groups: [
        FilterGroup(
          title: 'Type',
          children: [
            FilterOption(
              label: 'Sport',
              count: 10,
              value: sport,
              onChanged: onSport ?? (_) {},
            ),
            FilterOption(
              label: 'SUV',
              count: 12,
              value: false,
              onChanged: (_) {},
            ),
          ],
        ),
        FilterGroup(
          title: 'Capacity',
          children: [
            FilterOption(label: '2 Person', value: false, onChanged: (_) {}),
          ],
        ),
      ],
    );

void main() {
  testWidgets('largura 360, padding xxl, fundo surface e borda direita', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Align(alignment: Alignment.topLeft, child: _sidebar()),
      ),
    );
    expect(
      tester.getSize(find.byType(FilterSidebar)).width,
      AppSizes.filterSidebarWidth,
    );
    expect(tester.getTopLeft(find.text('TYPE')), const Offset(32, 32));
    final border = FilterSidebar.decoration.border! as Border;
    expect(FilterSidebar.decoration.color, AppColors.surface);
    expect(border.right.color, AppColors.divider);
    expect(border.right.width, AppSizes.dividerThickness);
  });

  testWidgets('título em maiúsculas, overline semibold textSecondary', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_sidebar()));
    expect(find.text('Type'), findsNothing);
    final style = tester.widget<Text>(find.text('TYPE')).style!;
    expect(style.fontSize, AppTextStyles.overline.fontSize);
    expect(style.letterSpacing, AppTextStyles.overline.letterSpacing);
    expect(style.fontWeight, AppFontWeights.semibold);
    expect(style.color, AppColors.textSecondary);
  });

  testWidgets('espaços: título → opções xl, opções xl, grupos huge', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_sidebar()));
    double top(Finder f) => tester.getTopLeft(f).dy;
    double bottom(Finder f) => tester.getBottomLeft(f).dy;
    final sport = find.byType(FilterOption).at(0);
    final suv = find.byType(FilterOption).at(1);
    expect(top(sport) - bottom(find.text('TYPE')), AppSizes.filterTitleGap);
    expect(top(suv) - bottom(sport), AppSizes.filterOptionGap);
    expect(top(find.text('CAPACITY')) - bottom(suv), AppSizes.filterGroupGap);
  });

  testWidgets('opção: rótulo h5 textMuted, contagem textSecondary, caixa 20', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_sidebar()));
    final texto = find.descendant(
      of: find.byType(FilterOption).first,
      matching: find.byType(RichText),
    );
    final rich = tester.widget<RichText>(texto);
    // Text.rich embrulha o span no estilo padrão: o nosso é o único filho.
    final span = (rich.text as TextSpan).children!.single as TextSpan;
    expect(span.toPlainText(), 'Sport (10)');
    expect(span.style!.fontSize, AppTextStyles.h5.fontSize);
    expect(span.style!.color, AppColors.textMuted);
    expect(
      (span.children!.single as TextSpan).style!.color,
      AppColors.textSecondary,
    );
    final box = find.descendant(
      of: find.byType(FilterOption).first,
      matching: find.byType(AppCheckboxBox),
    );
    expect(tester.getSize(box), const Size.square(AppSizes.checkboxSize));
    expect(
      tester.getTopLeft(texto).dx - tester.getTopRight(box).dx,
      AppSizes.filterCheckboxGap,
    );
  });

  testWidgets('tocar na linha alterna; semântica checkbox com contagem', (
    tester,
  ) async {
    bool? valor;
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(wrap(_sidebar(onSport: (v) => valor = v)));
    await tester.tap(find.textContaining('Sport'));
    expect(valor, isFalse);
    expect(
      tester.getSemantics(find.byType(FilterOption).first),
      matchesSemantics(
        label: 'Sport, 10',
        hasCheckedState: true,
        isChecked: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('layout: fundo da barra vai até o fim do conteúdo', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SingleChildScrollView(
          child: FilterSidebarLayout(
            sidebar: _sidebar(),
            child: const SizedBox(height: 900),
          ),
        ),
      ),
    );
    final fundo = find.descendant(
      of: find.byType(Positioned),
      matching: find.byWidgetPredicate(
        (w) => w is DecoratedBox && w.decoration == FilterSidebar.decoration,
      ),
    );
    expect(tester.getSize(fundo), const Size(AppSizes.filterSidebarWidth, 900));
  });
}

import 'package:design_to_code/design_system/components/app_divider/app_divider.dart';
import 'package:design_to_code/design_system/components/app_radio/app_radio.dart';
import 'package:design_to_code/design_system/components/rental_picker_panel/rental_picker_panel.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _painel({String? valor, VoidCallback? onTap}) => MaterialApp(
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: 582,
        child: RentalPickerPanel(
          label: 'Pick - Up',
          selected: true,
          onSelected: () {},
          fields: [
            RentalPickerField(
              label: 'Locations',
              hint: 'Select your city',
              value: valor,
              onTap: onTap,
            ),
            const RentalPickerField(label: 'Date', hint: 'Select your date'),
            const RentalPickerField(label: 'Time', hint: 'Select your time'),
          ],
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('radio, 3 colunas iguais e 2 linhas verticais', (tester) async {
    await tester.pumpWidget(_painel());
    expect(find.byType(AppRadio), findsOneWidget);
    expect(find.text('Pick - Up'), findsOneWidget);
    expect(find.byType(AppDivider), findsNWidgets(2));
    final larguras = [
      for (final t in ['Locations', 'Date', 'Time'])
        tester.getTopLeft(find.text(t)).dx,
    ];
    expect(
      larguras[1] - larguras[0],
      moreOrLessEquals(larguras[2] - larguras[1]),
    );
    expect(
      tester.getTopLeft(find.byType(AppRadio)).dx -
          tester.getTopLeft(find.byType(RentalPickerPanel)).dx,
      AppSizes.pickerPaddingHorizontal,
    );
  });

  testWidgets(
    'rótulo body bold; hint caption textSecondary; valor textPrimary',
    (tester) async {
      await tester.pumpWidget(_painel());
      final label = tester.widget<Text>(find.text('Locations')).style!;
      expect(label.fontSize, AppTextStyles.body.fontSize);
      expect(label.fontWeight, AppFontWeights.bold);
      final hint = tester.widget<Text>(find.text('Select your city')).style!;
      expect(hint.fontSize, AppTextStyles.caption.fontSize);
      expect(hint.color, AppColors.textSecondary);

      await tester.pumpWidget(_painel(valor: 'Semarang'));
      expect(find.text('Select your city'), findsNothing);
      expect(
        tester.widget<Text>(find.text('Semarang')).style!.color,
        AppColors.textPrimary,
      );
    },
  );

  testWidgets('toque na coluna chama onTap; semântica de botão', (
    tester,
  ) async {
    var toques = 0;
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_painel(onTap: () => toques++));
    await tester.tap(find.text('Select your city'));
    expect(toques, 1);
    expect(
      tester.getSemantics(find.text('Locations')),
      matchesSemantics(
        label: 'Locations',
        value: 'Select your city',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('narrow: padding lateral xl', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: SizedBox(
            width: 488,
            child: RentalPickerPanel(
              label: 'Pick - Up',
              selected: true,
              onSelected: () {},
              size: RentalPickerPanelSize.narrow,
              fields: const [
                RentalPickerField(label: 'Locations', hint: 'Select your city'),
              ],
            ),
          ),
        ),
      ),
    );
    expect(
      tester.getTopLeft(find.byType(AppRadio)).dx -
          tester.getTopLeft(find.byType(RentalPickerPanel)).dx,
      AppSizes.pickerPaddingHorizontalNarrow,
    );
  });
}

import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/app_select_field/app_select_field.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('hint em placeholder, seta iconSm e toque', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      wrap(
        AppSelectField(
          label: 'Locations',
          hint: 'Select your city',
          onTap: () => taps++,
        ),
      ),
    );

    final hint = tester.widget<Text>(find.text('Select your city'));
    expect(hint.style!.color, AppColors.placeholder);
    final seta = tester.widget<AppIcon>(find.byType(AppIcon));
    expect(seta.icon, AppIcons.arrowDown1Linear);
    expect(seta.size, AppSizes.iconSm);
    await tester.tap(find.text('Select your city'));
    expect(taps, 1);
  });

  testWidgets('valor escolhido em textPrimary', (tester) async {
    await tester.pumpWidget(
      wrap(
        AppSelectField(
          hint: 'Select your city',
          value: 'Semarang',
          onTap: () {},
        ),
      ),
    );
    expect(
      tester.widget<Text>(find.text('Semarang')).style!.color,
      AppColors.textPrimary,
    );
    expect(find.text('Select your city'), findsNothing);
  });

  testWidgets('semântica de botão com valor', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      wrap(
        AppSelectField(label: 'Time', hint: 'Select your time', onTap: () {}),
      ),
    );
    expect(
      tester.getSemantics(find.byType(AppSelectField)),
      matchesSemantics(
        label: 'Time',
        value: 'Select your time',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });
}

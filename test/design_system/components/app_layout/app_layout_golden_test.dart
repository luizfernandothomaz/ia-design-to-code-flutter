@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_layout/app_layout.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

Widget _item(int i) => Container(
  height: 80,
  alignment: Alignment.center,
  decoration: const BoxDecoration(
    color: AppColors.primarySoft,
    borderRadius: AppRadius.cardAll,
  ),
  child: Text('${i + 1}', style: AppTextStyles.h5.bold),
);

void main() {
  testWidgets('app_responsive_grid', (tester) async {
    // 3 colunas cabem em 1000 (mínimo 304 + gap 32); 5 itens = 2 linhas.
    await expectGolden(
      tester,
      name: 'app_responsive_grid',
      width: 1048,
      AppResponsiveGrid(
        maxColumns: 4,
        gap: AppSizes.pageGridGap,
        children: [for (var i = 0; i < 5; i++) _item(i)],
      ),
    );
  });
}

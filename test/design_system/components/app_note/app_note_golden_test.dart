@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/app_note/app_note.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_note', (tester) async {
    await expectGolden(
      tester,
      name: 'app_note',
      width: 640,
      const AppNote(
        icon: AppIcons.shieldTickLinear,
        title: 'All your data are safe',
        text:
            'We are using the most advanced security to provide you the best experience ever.',
      ),
    );
  });
}

@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_logo/app_logo.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_logo', (tester) async {
    await expectGolden(tester, name: 'app_logo', width: 200, const AppLogo());
  });
}

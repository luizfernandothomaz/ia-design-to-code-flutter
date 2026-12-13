@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_search_field/app_search_field.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_search_field', (tester) async {
    await expectGolden(
      tester,
      name: 'app_search_field',
      width: 540,
      AppSearchField(hint: 'Search something here', onFilter: () {}),
    );
  });
}

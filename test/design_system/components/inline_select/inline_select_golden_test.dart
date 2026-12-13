@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/inline_select/inline_select.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('inline_select', (tester) async {
    await expectGolden(
      tester,
      name: 'inline_select',
      width: 540,
      const InlineSelectRow(
        children: [
          InlineSelect(label: 'Locations', value: 'Kota Semarang', onTap: null),
          InlineSelect(label: 'Date', value: '20 July 2022', onTap: null),
          InlineSelect(label: 'Time', value: '07.00', onTap: null),
        ],
      ),
    );
  });
}

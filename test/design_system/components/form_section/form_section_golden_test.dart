@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_text_field/app_text_field.dart';
import 'package:design_to_code/design_system/components/form_section/form_section.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('form_section', (tester) async {
    await expectGolden(
      tester,
      name: 'form_section',
      width: 900,
      background: AppColors.background,
      const FormSection(
        title: 'Billing Info',
        subtitle: 'Please enter your billing info',
        step: 'Step 1 of 4',
        child: FormFieldColumn(
          children: [
            FormFieldRow(
              children: [
                AppTextField(label: 'Name', hint: 'Your name'),
                AppTextField(label: 'Phone Number', hint: 'Phone number'),
              ],
            ),
            FormFieldRow(
              children: [AppTextField(label: 'Address', hint: 'Address')],
            ),
          ],
        ),
      ),
    );
  });
}

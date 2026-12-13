@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_avatar/app_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('app_avatar', (tester) async {
    await expectGolden(
      tester,
      name: 'app_avatar',
      width: 120,
      const Row(
        children: [AppAvatar(image: mockAvatar, semanticLabel: 'Profile')],
      ),
    );
  });
}

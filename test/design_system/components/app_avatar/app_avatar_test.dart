import 'package:design_to_code/design_system/components/app_avatar/app_avatar.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('círculo de 44', (tester) async {
    await tester.pumpWidget(
      wrap(const AppAvatar(image: mockAvatar, semanticLabel: 'Profile')),
    );
    expect(
      tester.getSize(find.byType(AppAvatar)),
      const Size.square(AppSizes.avatarSize),
    );
    expect(find.byType(ClipOval), findsOneWidget);
  });

  testWidgets('com onTap vira botão', (tester) async {
    var toques = 0;
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      wrap(
        AppAvatar(
          image: mockAvatar,
          semanticLabel: 'Profile',
          onTap: () => toques++,
        ),
      ),
    );
    await tester.tap(find.byType(AppAvatar));
    expect(toques, 1);
    expect(
      tester.getSemantics(find.byType(AppAvatar)),
      matchesSemantics(label: 'Profile', isButton: true, hasTapAction: true),
    );
    handle.dispose();
  });

  testWidgets('tamanho grande: 56', (tester) async {
    await tester.pumpWidget(
      wrap(
        const AppAvatar(
          image: mockAvatar,
          semanticLabel: 'Alex',
          size: AppSizes.avatarSizeLarge,
        ),
      ),
    );
    expect(
      tester.getSize(find.byType(AppAvatar)),
      const Size.square(AppSizes.avatarSizeLarge),
    );
  });
}

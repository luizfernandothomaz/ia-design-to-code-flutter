import 'package:design_to_code/design_system/components/app_icon_button/app_icon_button.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

Finder _badge() => find.descendant(
  of: find.byType(AppIconButton),
  matching: find.byWidgetPredicate(
    (w) =>
        w is DecoratedBox &&
        (w.decoration as BoxDecoration).color == AppColors.error,
  ),
);

void main() {
  testWidgets('círculo de 44 com borda divider e ícone Lg textMuted', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        AppIconButton(
          icon: AppIcons.heartBold,
          semanticLabel: 'Favorites',
          onPressed: () {},
        ),
      ),
    );
    expect(
      tester.getSize(find.byType(AppIconButton)),
      const Size.square(AppSizes.iconButtonSize),
    );
    final icon = tester.widget<AppIcon>(find.byType(AppIcon));
    expect(icon.size, AppSizes.iconLg);
    expect(icon.color, AppColors.textMuted);
    final box =
        tester
                .widget<Container>(
                  find.descendant(
                    of: find.byType(AppIconButton),
                    matching: find.byType(Container),
                  ),
                )
                .decoration!
            as BoxDecoration;
    expect(box.shape, BoxShape.circle);
    expect((box.border! as Border).top.color, AppColors.divider);
    expect(_badge(), findsNothing);
  });

  testWidgets('badge: ponto error de 12 no canto superior direito', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        AppIconButton(
          icon: AppIcons.notificationBold,
          semanticLabel: 'Notifications',
          showBadge: true,
          onPressed: () {},
        ),
      ),
    );
    expect(_badge(), findsOneWidget);
    expect(tester.getSize(_badge()), const Size.square(AppSizes.badgeSize));
    expect(
      tester.getTopRight(_badge()),
      tester.getTopRight(find.byType(AppIconButton)),
    );
  });

  testWidgets('toque e semântica (badge avisa "new")', (tester) async {
    var toques = 0;
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      wrap(
        AppIconButton(
          icon: AppIcons.notificationBold,
          semanticLabel: 'Notifications',
          showBadge: true,
          onPressed: () => toques++,
        ),
      ),
    );
    await tester.tap(find.byType(AppIconButton));
    expect(toques, 1);
    expect(
      tester.getSemantics(find.byType(AppIconButton)),
      matchesSemantics(
        label: 'Notifications, new',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });
}

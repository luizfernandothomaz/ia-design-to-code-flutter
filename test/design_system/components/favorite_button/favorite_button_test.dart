import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/favorite_button/favorite_button.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

AppIcon _icone(WidgetTester tester) =>
    tester.widget<AppIcon>(find.byType(AppIcon));

void main() {
  testWidgets('marcado: coração cheio favorite; desmarcado: contorno', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(FavoriteButton(isFavorite: true, onChanged: (_) {})),
    );
    expect(_icone(tester).icon, AppIcons.heartBold);
    expect(_icone(tester).color, AppColors.favorite);
    expect(_icone(tester).size, AppSizes.favoriteSize);

    await tester.pumpWidget(
      wrap(FavoriteButton(isFavorite: false, onChanged: (_) {})),
    );
    expect(_icone(tester).icon, AppIcons.heartLinear);
    expect(_icone(tester).color, AppColors.textSecondary);
  });

  testWidgets('compact usa iconMd', (tester) async {
    await tester.pumpWidget(
      wrap(
        FavoriteButton(
          isFavorite: false,
          density: AppDensity.compact,
          onChanged: (_) {},
        ),
      ),
    );
    expect(_icone(tester).size, AppSizes.favoriteSizeCompact);
  });

  testWidgets('toque envia o valor invertido', (tester) async {
    bool? novo;
    await tester.pumpWidget(
      wrap(FavoriteButton(isFavorite: false, onChanged: (v) => novo = v)),
    );
    await tester.tap(find.byType(FavoriteButton));
    expect(novo, isTrue);
  });

  testWidgets('semântica: botão alternável com rótulo', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      wrap(FavoriteButton(isFavorite: true, onChanged: (_) {})),
    );
    expect(
      tester.getSemantics(find.byType(FavoriteButton)),
      matchesSemantics(
        label: 'Favorite',
        isButton: true,
        hasToggledState: true,
        isToggled: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('sem onChanged fica desabilitado', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      wrap(const FavoriteButton(isFavorite: false, onChanged: null)),
    );
    expect(
      tester.getSemantics(find.byType(FavoriteButton)),
      matchesSemantics(
        label: 'Favorite',
        isButton: true,
        hasToggledState: true,
        hasEnabledState: true,
      ),
    );
    handle.dispose();
  });
}

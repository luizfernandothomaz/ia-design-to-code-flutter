@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_button/app_button.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Espelha a página Button do Figma: para cada variante, uma linha por estado;
/// colunas = small, medium (label, ícone à esquerda, à direita, só ícone), large, card.
void main() {
  const estados = <String, Set<WidgetState>>{
    'enabled': {},
    'hover': {WidgetState.hovered},
    'pressed': {WidgetState.pressed},
    'focused': {WidgetState.focused},
    'disabled': {WidgetState.disabled},
  };

  Widget linha(AppButtonVariant variant, Set<WidgetState> states) {
    final enabled = !states.contains(WidgetState.disabled);
    VoidCallback? onPressed() => enabled ? () {} : null;
    WidgetStatesController ctrl() => WidgetStatesController({...states});

    Widget cell(Widget child) => Padding(
          padding: const EdgeInsets.only(right: AppSpacing.md),
          child: child,
        );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          cell(AppButton(label: 'Label', variant: variant, size: AppButtonSize.small,
              onPressed: onPressed(), statesController: ctrl())),
          cell(AppButton(label: 'Label', variant: variant,
              onPressed: onPressed(), statesController: ctrl())),
          cell(AppButton(label: 'Label', variant: variant,
              leadingIcon: AppIcons.messageLinear,
              onPressed: onPressed(), statesController: ctrl())),
          cell(AppButton(label: 'Label', variant: variant,
              trailingIcon: AppIcons.arrowDown1Linear,
              onPressed: onPressed(), statesController: ctrl())),
          cell(AppButton.icon(icon: AppIcons.messageLinear, semanticLabel: 'Mensagens',
              variant: variant, onPressed: onPressed(), statesController: ctrl())),
          cell(AppButton(label: 'Label', variant: variant, size: AppButtonSize.large,
              onPressed: onPressed(), statesController: ctrl())),
          cell(AppButton(label: 'Rent Now', variant: variant, size: AppButtonSize.card,
              onPressed: onPressed(), statesController: ctrl())),
        ],
      ),
    );
  }

  testWidgets('variantes x estados x tamanhos', (tester) async {
    tester.view
      ..devicePixelRatio = 2
      ..physicalSize = const Size(760 * 2, 1160 * 2);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: RepaintBoundary(
          key: const Key('grade'),
          child: ColoredBox(
            color: AppColors.background,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final variant in AppButtonVariant.values) ...[
                    for (final states in estados.values) linha(variant, states),
                    const SizedBox(height: AppSpacing.xl),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );

    // Os ícones carregam do asset bundle de forma assíncrona.
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 500)));
    await tester.pumpAndSettle();

    await expectLater(
      find.byKey(const Key('grade')),
      matchesGoldenFile('goldens/app_button_catalogo.png'),
    );
  });
}

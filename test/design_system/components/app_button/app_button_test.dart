import 'dart:convert';
import 'dart:io';

import 'package:design_to_code/design_system/components/app_button/app_button.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/gestures.dart';
import 'dart:ui' show SemanticsAction;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrap(Widget child) => Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: child),
    );

BoxDecoration _decoration(WidgetTester tester) {
  final container = tester.widget<Container>(
    find.descendant(of: find.byType(AppButton), matching: find.byType(Container)),
  );
  return container.decoration! as BoxDecoration;
}

/// Hover e anel de foco só aparecem em modo mouse/teclado (desktop/web).
void _modoTeclado() {
  FocusManager.instance.highlightStrategy = FocusHighlightStrategy.alwaysTraditional;
  addTearDown(() =>
      FocusManager.instance.highlightStrategy = FocusHighlightStrategy.automatic);
}

void main() {
  group('tamanhos batem com tokens.json', () {
    final json = jsonDecode(File('design/estilos/tokens.json').readAsStringSync())
        as Map<String, dynamic>;
    final botao = (json['componentes'] as Map)['botao'] as Map<String, dynamic>;
    final icone = (json['componentes'] as Map)['icone'] as Map<String, dynamic>;
    final esp = json['espacamento'] as Map<String, dynamic>;
    const estilos = {'caption': AppTextStyles.caption, 'body': AppTextStyles.body};

    for (final (size, sufixo) in [
      (AppButtonSize.small, 'Small'),
      (AppButtonSize.medium, 'Medium'),
      (AppButtonSize.large, 'Large'),
      (AppButtonSize.card, 'Card'),
    ]) {
      test(size.name, () {
        expect(size.height, botao['altura$sufixo']);
        expect(size.paddingHorizontal, esp[botao['paddingHorizontal$sufixo']]);
        expect(size.iconSize, icone[botao['icone$sufixo']]);
        expect(size.text, same(estilos[botao['texto$sufixo']]));
        expect(botao['pesoTexto'], 'semibold');
        expect(size.textStyle.fontWeight, AppFontWeights.semibold);
      });
    }
  });

  group('cores por estado (referência: Medium da página Button)', () {
    AppButtonColors c(AppButtonVariant v, Set<WidgetState> s) =>
        AppButtonColors.resolve(v, s);
    const p = AppButtonVariant.primary;
    const s = AppButtonVariant.secondary;
    const m = AppButtonVariant.minimal;
    const transparent = Color(0x00000000);

    test('primary', () {
      expect(c(p, {}), const AppButtonColors(
          background: AppColors.primary, foreground: AppColors.onPrimary, border: null));
      expect(c(p, {WidgetState.hovered}), c(p, {}));
      expect(c(p, {WidgetState.pressed}).background, AppColors.primaryPressed);
      expect(c(p, {WidgetState.focused}).border, AppColors.focusRing);
      expect(c(p, {WidgetState.disabled}).background, AppColors.primaryDisabled);
    });

    test('info', () {
      const i = AppButtonVariant.info;
      expect(c(i, {}), const AppButtonColors(
          background: AppColors.info, foreground: AppColors.onPrimary, border: null));
      expect(c(i, {WidgetState.pressed}).background, AppColors.infoPressed);
      expect(c(i, {WidgetState.focused}).border, AppColors.focusRing);
      expect(c(i, {WidgetState.disabled}).background, AppColors.infoDisabled);
    });

    test('secondary', () {
      expect(c(s, {}), const AppButtonColors(
          background: AppColors.surface, foreground: AppColors.textMuted,
          border: AppColors.border));
      expect(c(s, {WidgetState.hovered}), const AppButtonColors(
          background: AppColors.surface, foreground: AppColors.textPrimary,
          border: AppColors.borderHover));
      expect(c(s, {WidgetState.hovered, WidgetState.pressed}), const AppButtonColors(
          background: AppColors.surfacePressed, foreground: AppColors.textPrimary,
          border: AppColors.border));
      expect(c(s, {WidgetState.focused}), const AppButtonColors(
          background: AppColors.surface, foreground: AppColors.textMuted,
          border: AppColors.focusRing));
      expect(c(s, {WidgetState.disabled, WidgetState.hovered}), const AppButtonColors(
          background: AppColors.surface, foreground: AppColors.textDisabled,
          border: AppColors.borderSubtle));
    });

    test('minimal', () {
      expect(c(m, {}), const AppButtonColors(
          background: transparent, foreground: AppColors.textMuted, border: null));
      expect(c(m, {WidgetState.hovered}).background, AppColors.surface);
      expect(c(m, {WidgetState.pressed}).background, AppColors.surfacePressed);
      expect(c(m, {WidgetState.focused}), const AppButtonColors(
          background: transparent, foreground: AppColors.textPrimary,
          border: AppColors.focusRing));
      expect(c(m, {WidgetState.disabled}).foreground, AppColors.textDisabled);
    });
  });

  group('AppButton', () {
    testWidgets('mostra o label com a altura do tamanho e chama onPressed',
        (tester) async {
      var taps = 0;
      await tester.pumpWidget(_wrap(AppButton(label: 'Rent Now', onPressed: () => taps++)));

      expect(find.text('Rent Now'), findsOneWidget);
      expect(tester.getSize(find.byType(AppButton)).height, AppSizes.buttonHeightMedium);
      await tester.tap(find.byType(AppButton));
      expect(taps, 1);
    });

    testWidgets('desabilitado: não chama, cor disabled e semântica', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_wrap(const AppButton(label: 'Pagar', onPressed: null)));

      await tester.tap(find.byType(AppButton), warnIfMissed: false);
      expect(_decoration(tester).color, AppColors.primaryDisabled);
      expect(
        tester.getSemantics(find.byType(AppButton)),
        matchesSemantics(
          label: 'Pagar', isButton: true, hasEnabledState: true, isEnabled: false,
          isFocusable: false,
        ),
      );
      handle.dispose();
    });

    testWidgets('pressionar troca o fundo do primary', (tester) async {
      await tester.pumpWidget(_wrap(AppButton(label: 'Ok', onPressed: () {})));

      final gesture = await tester.startGesture(tester.getCenter(find.byType(AppButton)));
      await tester.pump();
      expect(_decoration(tester).color, AppColors.primaryPressed);
      await gesture.up();
      await tester.pump();
      expect(_decoration(tester).color, AppColors.primary);
    });

    testWidgets('ganhar foco não muda o tamanho', (tester) async {
      final focus = FocusNode();
      addTearDown(focus.dispose);
      _modoTeclado();
      await tester.pumpWidget(_wrap(AppButton(label: 'Ok', focusNode: focus, onPressed: () {})));
      final antes = tester.getSize(find.byType(AppButton));

      focus.requestFocus();
      await tester.pumpAndSettle();
      expect((_decoration(tester).border! as Border).top.color, AppColors.focusRing);
      expect(tester.getSize(find.byType(AppButton)), antes);
    });

    testWidgets('hover do mouse escurece a borda do secondary', (tester) async {
      _modoTeclado();
      await tester.pumpWidget(_wrap(AppButton(
        label: 'Filtrar', variant: AppButtonVariant.secondary, onPressed: () {},
      )));
      expect((_decoration(tester).border! as Border).top.color, AppColors.border);

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: tester.getCenter(find.byType(AppButton)));
      await tester.pump();
      expect((_decoration(tester).border! as Border).top.color, AppColors.borderHover);
      await mouse.removePointer();
    });

    testWidgets('foco por teclado mostra o anel e Enter ativa', (tester) async {
      var taps = 0;
      final focus = FocusNode();
      addTearDown(focus.dispose);
      _modoTeclado();
      await tester.pumpWidget(_wrap(AppButton(
        label: 'Ok', focusNode: focus, onPressed: () => taps++,
      )));

      focus.requestFocus();
      // O anel é ligado num callback pós-frame do FocusableActionDetector.
      await tester.pumpAndSettle();
      final border = _decoration(tester).border! as Border;
      expect(border.top.color, AppColors.focusRing);
      expect(border.top.width, AppSizes.focusBorderWidth);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(taps, 1);
    });

    testWidgets('ícones à esquerda/direita com o gap do token', (tester) async {
      await tester.pumpWidget(_wrap(AppButton(
        label: 'Label',
        leadingIcon: AppIcons.heartLinear,
        trailingIcon: AppIcons.arrowDown1Linear,
        onPressed: () {},
      )));

      final icons = tester.widgetList<AppIcon>(find.byType(AppIcon)).toList();
      expect(icons.map((i) => i.icon), [AppIcons.heartLinear, AppIcons.arrowDown1Linear]);
      expect(icons.every((i) => i.size == AppSizes.iconSm && i.color == AppColors.onPrimary),
          isTrue);
      final leading = tester.getTopRight(find.byType(AppIcon).first);
      final text = tester.getTopLeft(find.text('Label'));
      expect(text.dx - leading.dx, AppSizes.buttonIconGap);
    });

    testWidgets('icon-only: quadrado e com label de acessibilidade', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_wrap(AppButton.icon(
        icon: AppIcons.heartLinear,
        semanticLabel: 'Favoritar',
        size: AppButtonSize.large,
        onPressed: () {},
      )));

      expect(tester.getSize(find.byType(AppButton)),
          const Size.square(AppSizes.buttonHeightLarge));
      expect(tester.widget<AppIcon>(find.byType(AppIcon)).size, AppSizes.iconMd);
      expect(find.bySemanticsLabel('Favoritar'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('icon-only: leitor de tela consegue tocar', (tester) async {
      final handle = tester.ensureSemantics();
      var toques = 0;
      await tester.pumpWidget(_wrap(AppButton.icon(
        icon: AppIcons.heartLinear,
        semanticLabel: 'Favoritar',
        onPressed: () => toques++,
      )));

      tester.semantics.tap(find.semantics.byLabel('Favoritar'));
      expect(toques, 1);
      handle.dispose();
    });

    testWidgets('com texto: um único alvo de toque na semântica', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(_wrap(AppButton(label: 'Rent Now', onPressed: () {})));
      expect(
        find.semantics.byAction(SemanticsAction.tap).evaluate(),
        hasLength(1),
      );
      handle.dispose();
    });

    testWidgets('expand ocupa a largura disponível', (tester) async {
      await tester.pumpWidget(_wrap(SizedBox(
        width: 300,
        child: AppButton(label: 'Pagar', expand: true, onPressed: () {}),
      )));
      expect(tester.getSize(find.byType(AppButton)).width, 300);
    });
  });

  testWidgets('sem expand, fica com a largura do conteúdo mesmo em Column', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppButton(label: 'Rental Car', size: AppButtonSize.card, onPressed: () {}),
            ],
          ),
        ),
      ),
    );
    final largura = tester.getSize(find.byType(AppButton)).width;
    final texto = tester.getSize(find.text('Rental Car')).width;
    expect(
      largura,
      moreOrLessEquals(
        texto + 2 * AppSizes.buttonPaddingHorizontalCard + 2 * AppSizes.focusBorderWidth,
      ),
    );
  });
}

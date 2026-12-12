import 'dart:io';

import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vector_graphics/vector_graphics.dart';

Widget _wrap(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: Center(child: child));

void main() {
  group('catálogo', () {
    test('todo AppIcons tem arquivo e todo .svg da pasta está no catálogo', () {
      final arquivos = Directory('assets/icons')
          .listSync()
          .whereType<File>()
          .map((f) => f.uri.pathSegments.last)
          .where((n) => n.endsWith('.svg'))
          .map((n) => n.replaceFirst(RegExp(r'\.svg$'), ''))
          .toSet();
      expect(AppIcons.values.map((i) => i.fileName).toSet(), arquivos);
    });

    test('svg 24x24 sem moldura do Figma, texto, imagem ou link', () {
      for (final icon in AppIcons.values) {
        final svg = File(icon.assetPath).readAsStringSync();
        expect(svg, contains('width="24" height="24"'), reason: icon.name);
        expect(svg.toUpperCase(), isNot(contains('#7B61FF')), reason: icon.name);
        for (final proibido in ['<text', '<image', 'href']) {
          expect(svg, isNot(contains(proibido)), reason: '${icon.name}: $proibido');
        }
      }
    });
  });

  group('AppIcon', () {
    testWidgets('padrão: tamanho iconLg e cor textPrimary', (tester) async {
      await tester.pumpWidget(_wrap(const AppIcon(AppIcons.heartBold)));

      expect(tester.getSize(find.byType(AppIcon)), const Size.square(AppSizes.iconLg));
      final graphic = tester.widget<VectorGraphic>(find.byType(VectorGraphic));
      expect(graphic.colorFilter,
          const ColorFilter.mode(AppColors.textPrimary, BlendMode.srcIn));
      expect((graphic.loader as AssetBytesLoader).assetName,
          'assets/icons/heart-bold.svg');
    });

    testWidgets('respeita size e color', (tester) async {
      await tester.pumpWidget(_wrap(const AppIcon(
        AppIcons.starBold,
        size: AppSizes.iconMd,
        color: AppColors.rating,
      )));

      expect(tester.getSize(find.byType(AppIcon)), const Size.square(AppSizes.iconMd));
      final graphic = tester.widget<VectorGraphic>(find.byType(VectorGraphic));
      expect(graphic.colorFilter,
          const ColorFilter.mode(AppColors.rating, BlendMode.srcIn));
    });

    testWidgets('sem semanticLabel é decorativo; com label aparece na semântica',
        (tester) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(_wrap(const AppIcon(AppIcons.heartLinear)));
      expect(find.bySemanticsLabel('Favoritar'), findsNothing);
      expect(tester.widget<VectorGraphic>(find.byType(VectorGraphic)).excludeFromSemantics,
          isTrue);

      await tester.pumpWidget(_wrap(const AppIcon(
        AppIcons.heartLinear,
        semanticLabel: 'Favoritar',
      )));
      expect(find.bySemanticsLabel('Favoritar'), findsOneWidget);

      handle.dispose();
    });
  });
}

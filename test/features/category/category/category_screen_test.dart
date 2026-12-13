import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/components/app_footer/app_footer.dart';
import 'package:design_to_code/design_system/components/app_slider/app_slider.dart';
import 'package:design_to_code/design_system/components/app_top_bar/app_top_bar.dart';
import 'package:design_to_code/design_system/components/car_card/car_card.dart';
import 'package:design_to_code/design_system/components/favorite_button/favorite_button.dart';
import 'package:design_to_code/design_system/components/filter_sidebar/filter_sidebar.dart';
import 'package:design_to_code/design_system/components/rental_picker_panel/rental_picker_panel.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:design_to_code/features/category/category/category_mock.dart';
import 'package:design_to_code/features/category/category/category_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _abrir(WidgetTester tester) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(1440, 2204);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: CategoryScreen(data: categoryMock),
    ),
  );
}

bool _opcao(WidgetTester tester, String key) =>
    tester.widget<FilterOption>(find.byKey(Key(key))).value;

void main() {
  testWidgets('blocos da Category: barra, filtros, seletor, 9 cards, rodapé', (
    tester,
  ) async {
    await _abrir(tester);
    expect(find.byType(AppTopBar), findsOneWidget);
    expect(find.byType(FilterSidebar), findsOneWidget);
    expect(find.byType(RentalPickerPanel), findsNWidgets(2));
    expect(find.byType(CarCard), findsNWidgets(9));
    expect(find.byType(AppFooter), findsOneWidget);
    for (final t in ['TYPE', 'CAPACITY', 'PRICE']) {
      expect(find.text(t), findsOneWidget);
    }
    expect(find.text(r'Max. $100.00'), findsOneWidget);
    expect(find.text('Show more car'), findsOneWidget);
    expect(find.text('120 Car'), findsOneWidget);
  });

  testWidgets('filtros à esquerda (360) e grade com 3 cards por linha', (
    tester,
  ) async {
    await _abrir(tester);
    expect(
      tester.getRect(find.byType(FilterSidebar)).right,
      AppSizes.filterSidebarWidth,
    );
    final cards = find.byType(CarCard);
    final linha = [
      for (var i = 0; i < 3; i++) tester.getTopLeft(cards.at(i)).dy,
    ];
    expect(linha.toSet(), hasLength(1));
    expect(tester.getTopLeft(cards.at(3)).dy, greaterThan(linha.first));
    expect(
      tester.getTopLeft(cards.first).dx,
      AppSizes.filterSidebarWidth + AppSizes.categoryPadding,
    );
  });

  testWidgets('estado inicial dos filtros igual à imagem', (tester) async {
    await _abrir(tester);
    expect(_opcao(tester, 'category-type-Sport'), isTrue);
    expect(_opcao(tester, 'category-type-SUV'), isTrue);
    expect(_opcao(tester, 'category-type-MPV'), isFalse);
    expect(_opcao(tester, 'category-capacity-2 Person'), isTrue);
    expect(_opcao(tester, 'category-capacity-8 or More'), isTrue);
    expect(_opcao(tester, 'category-capacity-4 Person'), isFalse);
  });

  testWidgets('marcar filtro, mover o preço e favoritar', (tester) async {
    await _abrir(tester);
    await tester.tap(find.byKey(const Key('category-type-MPV')));
    await tester.pump();
    expect(_opcao(tester, 'category-type-MPV'), isTrue);

    final slider = tester.getRect(find.byType(AppSlider));
    await tester.tapAt(slider.centerLeft + const Offset(1, 0));
    await tester.pump();
    expect(find.text(r'Max. $0.00'), findsOneWidget);

    final fav = find.descendant(
      of: find.byKey(const Key('category-car-car-2')),
      matching: find.byType(FavoriteButton),
    );
    expect(tester.widget<FavoriteButton>(fav).isFavorite, isFalse);
    await tester.tap(fav);
    await tester.pump();
    expect(tester.widget<FavoriteButton>(fav).isFavorite, isTrue);
  });

  testWidgets('elementos interativos têm Key', (tester) async {
    await _abrir(tester);
    for (final key in [
      'category-search',
      'category-favorites',
      'category-notifications',
      'category-settings',
      'category-profile',
      'category-filters',
      'category-price',
      'category-picker-pickUp',
      'category-picker-dropOff',
      'category-swap',
      'category-show-more',
      'category-car-car-1',
    ]) {
      expect(find.byKey(Key(key)), findsOneWidget, reason: key);
    }
  });
}

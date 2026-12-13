import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/components/app_footer/app_footer.dart';
import 'package:design_to_code/design_system/components/app_top_bar/app_top_bar.dart';
import 'package:design_to_code/design_system/components/car_card/car_card.dart';
import 'package:design_to_code/design_system/components/car_detail_panel/car_detail_panel.dart';
import 'package:design_to_code/design_system/components/car_gallery/car_gallery.dart';
import 'package:design_to_code/design_system/components/favorite_button/favorite_button.dart';
import 'package:design_to_code/design_system/components/filter_sidebar/filter_sidebar.dart';
import 'package:design_to_code/design_system/components/promo_banner/promo_banner.dart';
import 'package:design_to_code/design_system/components/review_list/review_list.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:design_to_code/features/detail/detail/detail_mock.dart';
import 'package:design_to_code/features/detail/detail/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _abrir(WidgetTester tester) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(1440, 2620);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: DetailScreen(data: detailMock),
    ),
  );
}

void main() {
  testWidgets('blocos da Detail na ordem da imagem', (tester) async {
    await _abrir(tester);
    expect(find.byType(AppTopBar), findsOneWidget);
    expect(find.byType(FilterSidebar), findsOneWidget);
    expect(find.byType(CarGallery), findsOneWidget);
    expect(find.byType(CarDetailPanel), findsOneWidget);
    expect(find.byType(ReviewList), findsOneWidget);
    expect(find.byType(ReviewItem), findsNWidgets(2));
    expect(find.byType(CarCard), findsNWidgets(6));
    expect(find.byType(AppFooter), findsOneWidget);

    double y(Finder f) => tester.getTopLeft(f).dy;
    expect(y(find.byType(CarGallery)), y(find.byType(CarDetailPanel)));
    expect(y(find.byType(ReviewList)), greaterThan(y(find.byType(CarGallery))));
    expect(y(find.text('Recent Car')), greaterThan(y(find.byType(ReviewList))));
    expect(
      y(find.text('Recomendation Car')),
      greaterThan(y(find.text('Recent Car'))),
    );
  });

  testWidgets('galeria e painel lado a lado, com a mesma altura', (
    tester,
  ) async {
    await _abrir(tester);
    final galeria = tester.getRect(find.byType(CarGallery));
    final painel = tester.getRect(find.byType(CarDetailPanel));
    expect(painel.height, galeria.height);
    expect(painel.left - galeria.right, AppSizes.detailSectionGap);
    expect(galeria.width, painel.width);
  });

  testWidgets('dados do mock: carro, specs, reviews', (tester) async {
    await _abrir(tester);
    expect(find.text('Nissan GT - R'), findsNWidgets(2));
    expect(find.text('440+ Reviewer'), findsOneWidget);
    for (final t in ['Type Car', 'Sport', 'Capacity', '2 Person', '70L']) {
      expect(find.text(t), findsWidgets, reason: t);
    }
    expect(find.text('13'), findsOneWidget);
    expect(find.text('Alex Stanton'), findsOneWidget);
    expect(find.text('Skylar Dias'), findsOneWidget);
    expect(find.text('Show All'), findsOneWidget);
    expect(find.text('View All'), findsNWidgets(2));
  });

  testWidgets('trocar a foto pela miniatura', (tester) async {
    await _abrir(tester);
    expect(find.byType(PromoBanner), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Photo 2'));
    await tester.pump();
    expect(find.byType(PromoBanner), findsNothing);
    expect(tester.widget<CarGallery>(find.byType(CarGallery)).selectedIndex, 1);
  });

  testWidgets('favoritar no painel e nos cards', (tester) async {
    await _abrir(tester);
    final painelFav = find.descendant(
      of: find.byType(CarDetailPanel),
      matching: find.byType(FavoriteButton),
    );
    expect(tester.widget<FavoriteButton>(painelFav).isFavorite, isTrue);
    await tester.tap(painelFav);
    await tester.pump();
    expect(tester.widget<FavoriteButton>(painelFav).isFavorite, isFalse);

    final cardFav = find.descendant(
      of: find.byKey(const Key('detail-car-car-3')),
      matching: find.byType(FavoriteButton),
    );
    await tester.tap(cardFav);
    await tester.pump();
    expect(tester.widget<FavoriteButton>(cardFav).isFavorite, isTrue);
  });

  testWidgets('elementos interativos têm Key', (tester) async {
    await _abrir(tester);
    for (final key in [
      'detail-search',
      'detail-favorites',
      'detail-notifications',
      'detail-settings',
      'detail-profile',
      'detail-filters',
      'detail-price',
      'detail-gallery',
      'detail-panel',
      'detail-rent',
      'detail-reviews',
      'detail-view-all-recent',
      'detail-view-all-recommendation',
      'detail-car-car-1',
    ]) {
      expect(find.byKey(Key(key)), findsOneWidget, reason: key);
    }
  });
}

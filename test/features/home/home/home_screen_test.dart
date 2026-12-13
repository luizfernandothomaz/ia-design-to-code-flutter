import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/components/app_footer/app_footer.dart';
import 'package:design_to_code/design_system/components/app_top_bar/app_top_bar.dart';
import 'package:design_to_code/design_system/components/car_card/car_card.dart';
import 'package:design_to_code/design_system/components/favorite_button/favorite_button.dart';
import 'package:design_to_code/design_system/components/promo_banner/promo_banner.dart';
import 'package:design_to_code/design_system/components/rental_picker_panel/rental_picker_panel.dart';
import 'package:design_to_code/features/home/home/home_mock.dart';
import 'package:design_to_code/features/home/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _abrir(WidgetTester tester) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(1440, 2724);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: HomeScreen(data: homeMock),
    ),
  );
}

bool _favorito(WidgetTester tester, String id) => tester
    .widget<FavoriteButton>(
      find.descendant(
        of: find.byKey(Key('home-car-$id')),
        matching: find.byType(FavoriteButton),
      ),
    )
    .isFavorite;

void main() {
  testWidgets('blocos da Home na ordem da imagem', (tester) async {
    await _abrir(tester);
    expect(find.byType(AppTopBar), findsOneWidget);
    expect(find.byType(PromoBanner), findsNWidgets(2));
    expect(find.byType(RentalPickerPanel), findsNWidgets(2));
    expect(find.byType(CarCard), findsNWidgets(12));
    expect(find.byType(AppFooter), findsOneWidget);

    double y(Finder f) => tester.getTopLeft(f).dy;
    expect(
      y(find.byType(AppTopBar)),
      lessThan(y(find.byType(PromoBanner).first)),
    );
    expect(
      y(find.byType(PromoBanner).first),
      lessThan(y(find.byType(RentalPickerPanel).first)),
    );
    expect(
      y(find.text('Popular Car')),
      lessThan(y(find.byType(CarCard).first)),
    );
    expect(
      y(find.text('Recomendation Car')),
      lessThan(y(find.byKey(const Key('home-car-car-5')))),
    );
    expect(y(find.byType(CarCard).last), lessThan(y(find.byType(AppFooter))));
  });

  testWidgets('dados do mock: carros, preços e textos', (tester) async {
    await _abrir(tester);
    expect(find.text('Koenigsegg'), findsOneWidget);
    expect(find.text('Nissan GT - R'), findsNWidgets(2));
    expect(find.text(r'$100.00'), findsNWidgets(2));
    expect(find.text('Rent Now'), findsNWidgets(12));
    expect(find.text('Show more car'), findsOneWidget);
    expect(find.text('120 Car'), findsOneWidget);
    expect(find.text('Select your city'), findsNWidgets(2));
  });

  testWidgets('grade com 4 cards por linha', (tester) async {
    await _abrir(tester);
    final cards = find.byType(CarCard);
    final primeiraLinha = [
      for (var i = 0; i < 4; i++) tester.getTopLeft(cards.at(i)).dy,
    ];
    expect(primeiraLinha.toSet(), hasLength(1));
    expect(tester.getTopLeft(cards.at(4)).dy, greaterThan(primeiraLinha.first));
  });

  testWidgets('favoritar e desfavoritar um carro', (tester) async {
    await _abrir(tester);
    expect(_favorito(tester, 'car-2'), isFalse);
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('home-car-car-2')),
        matching: find.byType(FavoriteButton),
      ),
    );
    await tester.pump();
    expect(_favorito(tester, 'car-2'), isTrue);

    expect(_favorito(tester, 'car-1'), isTrue);
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('home-car-car-1')),
        matching: find.byType(FavoriteButton),
      ),
    );
    await tester.pump();
    expect(_favorito(tester, 'car-1'), isFalse);
  });

  testWidgets('elementos interativos têm Key', (tester) async {
    await _abrir(tester);
    for (final key in [
      'home-search',
      'home-favorites',
      'home-notifications',
      'home-settings',
      'home-profile',
      'home-banner-0',
      'home-banner-1',
      'home-picker-pickUp',
      'home-picker-dropOff',
      'home-swap',
      'home-view-all',
      'home-show-more',
    ]) {
      expect(find.byKey(Key(key)), findsOneWidget, reason: key);
    }
  });
}

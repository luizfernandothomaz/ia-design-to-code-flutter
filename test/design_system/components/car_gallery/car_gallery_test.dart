import 'package:design_to_code/design_system/components/car_gallery/car_gallery.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

List<CarGalleryItem> _items() => [
  for (var i = 0; i < 3; i++)
    CarGalleryItem(
      semanticLabel: 'Photo ${i + 1}',
      main: SizedBox.expand(key: Key('main-$i')),
      thumbnail: SizedBox.expand(key: Key('thumb-$i')),
    ),
];

Widget _gallery(int selected, {ValueChanged<int>? onSelected}) => MaterialApp(
  home: Scaffold(
    body: Center(
      child: SizedBox(
        width: 492,
        child: CarGallery(
          items: _items(),
          selectedIndex: selected,
          onSelected: onSelected ?? (_) {},
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('imagem 360, miniaturas 124 a xl, altura total', (tester) async {
    await tester.pumpWidget(_gallery(0));
    expect(tester.getSize(find.byType(CarGallery)).height, CarGallery.height);
    expect(
      tester.getSize(find.byKey(const Key('main-0'))).height,
      AppSizes.galleryImageHeight,
    );
    final t1 = tester.getRect(find.byKey(const Key('thumb-1')));
    final t2 = tester.getRect(find.byKey(const Key('thumb-2')));
    expect(t1.height, AppSizes.galleryThumbnailHeight);
    expect(t2.left - t1.right, AppSizes.galleryThumbnailGap);
    expect(t1.width, t2.width);
  });

  testWidgets('selecionada: borda primary 2 e respiro 8', (tester) async {
    await tester.pumpWidget(_gallery(0));
    final t0 = tester.getRect(find.byKey(const Key('thumb-0')));
    final t1 = tester.getRect(find.byKey(const Key('thumb-1')));
    expect(
      t1.height - t0.height,
      2 * (AppSizes.gallerySelectionBorder + AppSizes.gallerySelectionPadding),
    );
    final borda = tester.widget<Container>(
      find.ancestor(
        of: find.byKey(const Key('thumb-0')),
        matching: find.byType(Container),
      ),
    );
    final border = (borda.decoration! as BoxDecoration).border! as Border;
    expect(border.top.color, AppColors.primary);
    expect(border.top.width, AppSizes.gallerySelectionBorder);
  });

  testWidgets('tocar na miniatura chama onSelected; semântica', (tester) async {
    int? escolhida;
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_gallery(0, onSelected: (i) => escolhida = i));
    await tester.tap(find.byKey(const Key('thumb-2')));
    expect(escolhida, 2);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Photo 1')),
      matchesSemantics(
        label: 'Photo 1',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('mostra grande o item escolhido', (tester) async {
    await tester.pumpWidget(_gallery(1));
    expect(find.byKey(const Key('main-1')), findsOneWidget);
    expect(find.byKey(const Key('main-0')), findsNothing);
  });
}

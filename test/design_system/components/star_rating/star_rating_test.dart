import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/star_rating/star_rating.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

List<AppIcon> _estrelas(WidgetTester tester) =>
    tester.widgetList<AppIcon>(find.byType(AppIcon)).toList();

void main() {
  testWidgets('4 de 5: quatro cheias em rating, uma em contorno', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(const StarRating(rating: 4)));
    final estrelas = _estrelas(tester);
    expect(estrelas, hasLength(5));
    expect(
      estrelas.take(4).map((e) => e.icon),
      everyElement(AppIcons.starBold),
    );
    expect(
      estrelas.take(4).map((e) => e.color),
      everyElement(AppColors.rating),
    );
    expect(estrelas.last.icon, AppIcons.starLinear);
    expect(estrelas.last.color, AppColors.textSecondary);
  });

  testWidgets('tamanho e espaçamento por densidade', (tester) async {
    await tester.pumpWidget(wrap(const StarRating(rating: 3)));
    expect(
      tester.getSize(find.byType(StarRating)),
      const Size(
        5 * AppSizes.ratingStarSize + 4 * AppSizes.ratingStarGap,
        AppSizes.ratingStarSize,
      ),
    );

    await tester.pumpWidget(
      wrap(const StarRating(rating: 3, density: AppDensity.compact)),
    );
    expect(
      _estrelas(tester).map((e) => e.size),
      everyElement(AppSizes.ratingStarSizeCompact),
    );
  });

  testWidgets('semântica descreve a nota', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(wrap(const StarRating(rating: 4)));
    expect(
      tester.getSemantics(find.byType(StarRating)),
      matchesSemantics(label: '4 of 5 stars'),
    );
    handle.dispose();
  });
}

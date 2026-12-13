import 'package:design_to_code/design_system/components/app_avatar/app_avatar.dart';
import 'package:design_to_code/design_system/components/app_count_badge/app_count_badge.dart';
import 'package:design_to_code/design_system/components/review_list/review_list.dart';
import 'package:design_to_code/design_system/components/star_rating/star_rating.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'dart:ui' show SemanticsAction;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_images.dart';

ReviewItem _review(String name) => ReviewItem(
  avatar: mockReviewer1,
  name: name,
  role: 'CEO at Bukalapak',
  date: '21 July 2022',
  rating: 4,
  text: 'We are very happy with the service.',
);

Widget _lista({VoidCallback? onShowAll, String? showAll = 'Show All'}) =>
    MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            width: 1016,
            child: ReviewList(
              title: 'Reviews',
              count: 13,
              reviews: [_review('Alex Stanton'), _review('Skylar Dias')],
              showAllLabel: showAll,
              onShowAll: onShowAll ?? () {},
            ),
          ),
        ),
      ),
    );

void main() {
  testWidgets('título h5 semibold com selo; avatar 56; estrelas', (
    tester,
  ) async {
    await tester.pumpWidget(_lista());
    final titulo = tester.widget<Text>(find.text('Reviews')).style!;
    expect(titulo.fontSize, AppTextStyles.h5.fontSize);
    expect(titulo.fontWeight, AppFontWeights.semibold);
    expect(tester.widget<AppCountBadge>(find.byType(AppCountBadge)).count, 13);
    expect(
      tester.getTopLeft(find.byType(AppCountBadge)).dx -
          tester.getTopRight(find.text('Reviews')).dx,
      AppSizes.reviewsTitleBadgeGap,
    );
    expect(
      tester.getSize(find.byType(AppAvatar).first),
      const Size.square(AppSizes.avatarSizeLarge),
    );
    expect(find.byType(StarRating), findsNWidgets(2));
  });

  testWidgets(
    'item: nome h5 bold, cargo e data textSecondary, texto textMuted',
    (tester) async {
      await tester.pumpWidget(_lista());
      final nome = tester.widget<Text>(find.text('Alex Stanton')).style!;
      expect(nome.fontWeight, AppFontWeights.bold);
      expect(nome.color, AppColors.textPrimary);
      expect(
        tester.widget<Text>(find.text('CEO at Bukalapak').first).style!.color,
        AppColors.textSecondary,
      );
      final texto = tester
          .widget<Text>(find.textContaining('very happy').first)
          .style!;
      expect(texto.fontSize, AppTextStyles.bodySmall.fontSize);
      expect(texto.color, AppColors.textMuted);
      expect(
        tester.getTopLeft(find.text('Alex Stanton')).dx -
            tester.getTopRight(find.byType(AppAvatar).first).dx,
        AppSizes.reviewAvatarGap,
      );
    },
  );

  testWidgets('Show All chama onShowAll; sem rótulo, não aparece', (
    tester,
  ) async {
    var cliques = 0;
    await tester.pumpWidget(_lista(onShowAll: () => cliques++));
    await tester.tap(find.text('Show All'));
    expect(cliques, 1);
    await tester.pumpWidget(_lista(showAll: null));
    expect(find.text('Show All'), findsNothing);
  });

  testWidgets('Show All: um único alvo de toque para o leitor de tela', (
    tester,
  ) async {
    final semantica = tester.ensureSemantics();
    var cliques = 0;
    await tester.pumpWidget(_lista(onShowAll: () => cliques++));
    final alvos = find.semantics.byAction(SemanticsAction.tap).evaluate();
    expect(alvos, hasLength(1));
    tester.semantics.tap(find.semantics.byAction(SemanticsAction.tap));
    expect(cliques, 1);
    semantica.dispose();
  });
}

import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_avatar/app_avatar.dart';
import '../app_count_badge/app_count_badge.dart';
import '../app_icon/app_icon.dart';
import '../app_link/app_link.dart';
import '../star_rating/star_rating.dart';

/// Uma avaliação: foto, nome, cargo, data, estrelas e texto.
class ReviewItem extends StatelessWidget {
  const ReviewItem({
    super.key,
    required this.avatar,
    required this.name,
    required this.role,
    required this.date,
    required this.rating,
    required this.text,
  });

  final ImageProvider avatar;
  final String name;
  final String role;
  final String date;
  final int rating;
  final String text;

  static final nameStyle = AppTextStyles.h5.bold.copyWith(
    color: AppColors.textPrimary,
  );
  static final metaStyle = AppTextStyles.bodySmall.medium.copyWith(
    color: AppColors.textSecondary,
  );
  static final textStyle = AppTextStyles.bodySmall.regular.copyWith(
    color: AppColors.textMuted,
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppAvatar(
          image: avatar,
          semanticLabel: name,
          size: AppSizes.avatarSizeLarge,
        ),
        const SizedBox(width: AppSizes.reviewAvatarGap),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: nameStyle),
                        Text(role, style: metaStyle),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(date, style: metaStyle),
                      StarRating(rating: rating),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.reviewTextGap),
              Text(text, style: textStyle),
            ],
          ),
        ),
      ],
    );
  }
}

/// Card de avaliações: título com selo de contagem, lista e "Show All".
class ReviewList extends StatelessWidget {
  const ReviewList({
    super.key,
    required this.title,
    required this.count,
    required this.reviews,
    this.showAllLabel,
    this.onShowAll,
  });

  final String title;
  final int count;
  final List<ReviewItem> reviews;

  /// null = sem "Show All".
  final String? showAllLabel;
  final VoidCallback? onShowAll;

  static final titleStyle = AppTextStyles.h5.semibold.copyWith(
    color: AppColors.textPrimary,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.reviewsPadding),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Semantics(header: true, child: Text(title, style: titleStyle)),
              const SizedBox(width: AppSizes.reviewsTitleBadgeGap),
              AppCountBadge(count: count),
            ],
          ),
          const SizedBox(height: AppSizes.reviewsHeaderGap),
          for (var i = 0; i < reviews.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSizes.reviewsItemGap),
            reviews[i],
          ],
          if (showAllLabel != null) ...[
            const SizedBox(height: AppSizes.reviewsShowAllGap),
            Center(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                // A seta também aciona, mas para o leitor de tela o alvo é
                // só o link (um alvo por ação).
                excludeFromSemantics: true,
                onTap: onShowAll,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppLink(
                      label: showAllLabel!,
                      onTap: onShowAll,
                      tone: AppLinkTone.muted,
                    ),
                    const SizedBox(width: AppSizes.buttonIconGap),
                    const AppIcon(
                      AppIcons.arrowDown1Linear,
                      size: AppSizes.iconMd,
                      color: AppColors.textMuted,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

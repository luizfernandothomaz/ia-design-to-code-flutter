import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_density.dart';

export '../app_density.dart';

/// Cabeçalho de seção: título, subtítulo opcional e passo opcional à direita
/// ("Step 1 of 4"). No web o passo fica na linha do subtítulo; no mobile, na
/// linha do título.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.step,
    this.density = AppDensity.regular,
  });

  final String title;
  final String? subtitle;
  final String? step;
  final AppDensity density;

  TextStyle get titleStyle => switch (density) {
        AppDensity.regular => AppTextStyles.h5.bold,
        AppDensity.compact => AppTextStyles.body.bold,
      }.copyWith(color: AppColors.textPrimary);

  TextStyle get subtitleStyle => switch (density) {
        AppDensity.regular => AppTextStyles.bodySmall.medium,
        AppDensity.compact => AppTextStyles.caption.medium,
      }.copyWith(color: AppColors.textSecondary);

  @override
  Widget build(BuildContext context) {
    final stepAtBottom = density == AppDensity.regular;
    return Row(
      crossAxisAlignment:
          stepAtBottom ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(header: true, child: Text(title, style: titleStyle)),
              if (subtitle != null) Text(subtitle!, style: subtitleStyle),
            ],
          ),
        ),
        if (step != null) ...[
          const SizedBox(width: AppSpacing.md),
          Text(step!, style: subtitleStyle),
        ],
      ],
    );
  }
}

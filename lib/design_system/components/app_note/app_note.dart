import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_icon/app_icon.dart';

/// Nota informativa: ícone, título e texto empilhados
/// (ex.: "All your data are safe").
class AppNote extends StatelessWidget {
  const AppNote({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
  });

  final AppIcons icon;
  final String title;
  final String text;

  static final titleStyle = AppTextStyles.body.semibold.copyWith(
    color: AppColors.textPrimary,
  );
  static final textStyle = AppTextStyles.bodySmall.medium.copyWith(
    color: AppColors.textSecondary,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppIcon(
          icon,
          size: AppSizes.noteIconSize,
          color: AppColors.textPrimary,
        ),
        const SizedBox(height: AppSizes.noteIconGap),
        Text(title, style: titleStyle),
        const SizedBox(height: AppSizes.noteTitleGap),
        Text(text, style: textStyle),
      ],
    );
  }
}

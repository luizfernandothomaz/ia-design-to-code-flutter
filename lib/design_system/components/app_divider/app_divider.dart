import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Linha divisória horizontal de 1 pt na cor `divider`.
class AppDivider extends StatelessWidget {
  const AppDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: AppSizes.dividerThickness,
      width: double.infinity,
      child: ColoredBox(color: AppColors.divider),
    );
  }
}

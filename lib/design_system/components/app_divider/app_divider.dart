import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Linha divisória de 1 pt na cor `divider`. Horizontal ocupa a largura;
/// vertical ocupa a altura que o pai der (ex.: `IntrinsicHeight`).
class AppDivider extends StatelessWidget {
  const AppDivider({super.key}) : axis = Axis.horizontal;

  const AppDivider.vertical({super.key}) : axis = Axis.vertical;

  final Axis axis;

  @override
  Widget build(BuildContext context) {
    final horizontal = axis == Axis.horizontal;
    return SizedBox(
      height: horizontal ? AppSizes.dividerThickness : double.infinity,
      width: horizontal ? double.infinity : AppSizes.dividerThickness,
      child: const ColoredBox(color: AppColors.divider),
    );
  }
}

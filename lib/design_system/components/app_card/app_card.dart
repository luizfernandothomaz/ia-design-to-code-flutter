import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_density.dart';

export '../app_density.dart';

/// Superfície branca com raio de card. Base dos cards das telas.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.density = AppDensity.regular,
    this.width,
    this.height,
  });

  final Widget child;
  final AppDensity density;
  final double? width;
  final double? height;

  double get padding => switch (density) {
    AppDensity.regular => AppSizes.cardPadding,
    AppDensity.compact => AppSizes.cardPaddingCompact,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.cardAll,
      ),
      child: child,
    );
  }
}

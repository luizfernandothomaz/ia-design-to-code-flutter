import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Regras de layout por largura da janela (ver [AppBreakpoints]).
abstract final class AppLayout {
  /// true a partir de [AppBreakpoints.wide]: colunas lado a lado.
  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppBreakpoints.wide;
}

/// Mantém a tela com pelo menos [AppBreakpoints.minimum] de largura; numa
/// janela mais estreita, rola na horizontal (até existirem os frames
/// mobile/tablet).
class AppMinWidth extends StatelessWidget {
  const AppMinWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= AppBreakpoints.minimum) return child;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(width: AppBreakpoints.minimum, child: child),
        );
      },
    );
  }
}

/// Grade em linhas de colunas iguais. Usa até [maxColumns] colunas e perde
/// colunas quando o item ficaria mais estreito que [minItemWidth].
class AppResponsiveGrid extends StatelessWidget {
  const AppResponsiveGrid({
    super.key,
    required this.children,
    required this.maxColumns,
    required this.gap,
    this.minItemWidth = AppSizes.carCardMinWidth,
  });

  final List<Widget> children;
  final int maxColumns;
  final double gap;
  final double minItemWidth;

  /// Colunas que cabem em [width].
  int columnsFor(double width) {
    final fit = ((width + gap) / (minItemWidth + gap)).floor();
    return math.max(1, math.min(maxColumns, fit));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = columnsFor(constraints.maxWidth);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var r = 0; r * columns < children.length; r++) ...[
              if (r > 0) SizedBox(height: gap),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var c = 0; c < columns; c++) ...[
                    if (c > 0) SizedBox(width: gap),
                    Expanded(
                      child: r * columns + c < children.length
                          ? children[r * columns + c]
                          : const SizedBox(),
                    ),
                  ],
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}

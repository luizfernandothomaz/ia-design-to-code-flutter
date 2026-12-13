import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_divider/app_divider.dart';
import '../app_link/app_link.dart';
import '../app_logo/app_logo.dart';

class AppFooterLink {
  const AppFooterLink(this.label, {this.onTap});

  final String label;
  final VoidCallback? onTap;
}

class AppFooterColumn {
  const AppFooterColumn({required this.title, required this.links});

  final String title;
  final List<AppFooterLink> links;
}

/// Rodapé web: logo e descrição à esquerda, colunas de links à direita,
/// divisória e linha de copyright com links legais.
class AppFooter extends StatelessWidget {
  const AppFooter({
    super.key,
    required this.description,
    required this.columns,
    required this.copyright,
    required this.legalLinks,
  });

  /// Quebras de linha vêm do texto.
  final String description;
  final List<AppFooterColumn> columns;
  final String copyright;
  final List<AppFooterLink> legalLinks;

  static final titleStyle =
      AppTextStyles.h5.semibold.copyWith(color: AppColors.textPrimary);
  static final descriptionStyle =
      AppTextStyles.body.medium.copyWith(color: AppColors.textMuted);
  static final copyrightStyle =
      AppTextStyles.body.semibold.copyWith(color: AppColors.textPrimary);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.all(AppSizes.footerPadding),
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
                    const AppLogo(),
                    const SizedBox(height: AppSizes.footerLogoGap),
                    Text(description, style: descriptionStyle),
                  ],
                ),
              ),
              for (var i = 0; i < columns.length; i++) ...[
                if (i > 0) const SizedBox(width: AppSizes.footerColumnGap),
                _FooterColumn(column: columns[i]),
              ],
            ],
          ),
          const SizedBox(height: AppSizes.footerDividerGap),
          const AppDivider(),
          const SizedBox(height: AppSizes.footerBottomGap),
          Row(
            children: [
              Expanded(child: Text(copyright, style: copyrightStyle)),
              for (var i = 0; i < legalLinks.length; i++) ...[
                if (i > 0) const SizedBox(width: AppSizes.footerLegalGap),
                AppLink(
                  label: legalLinks[i].label,
                  onTap: legalLinks[i].onTap,
                  tone: AppLinkTone.strong,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  const _FooterColumn({required this.column});

  final AppFooterColumn column;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(column.title, style: AppFooter.titleStyle),
        ),
        const SizedBox(height: AppSizes.footerTitleGap),
        for (var i = 0; i < column.links.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.footerLinkGap),
          AppLink(
            label: column.links[i].label,
            onTap: column.links[i].onTap,
            tone: AppLinkTone.muted,
          ),
        ],
      ],
    );
  }
}

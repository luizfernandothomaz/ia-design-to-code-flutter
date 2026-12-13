import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_card/app_card.dart';
import '../section_header/section_header.dart';

/// Card de uma etapa do formulário (Billing Info, Rental Info...): cabeçalho
/// com título, subtítulo e passo, e o conteúdo abaixo.
class FormSection extends StatelessWidget {
  const FormSection({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.step,
  });

  final String title;
  final String? subtitle;

  /// Ex.: "Step 1 of 4".
  final String? step;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: title, subtitle: subtitle, step: step),
          const SizedBox(height: AppSizes.formSectionHeaderGap),
          child,
        ],
      ),
    );
  }
}

/// Linha de campos em colunas iguais, a [AppSizes.formColumnGap]. Uma linha
/// com menos campos que [columns] deixa o resto vazio (ex.: Time sozinho).
class FormFieldRow extends StatelessWidget {
  const FormFieldRow({super.key, required this.children, this.columns = 2});

  final List<Widget> children;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < columns; i++) ...[
          if (i > 0) const SizedBox(width: AppSizes.formColumnGap),
          Expanded(child: i < children.length ? children[i] : const SizedBox()),
        ],
      ],
    );
  }
}

/// Campos empilhados a [AppSizes.formRowGap].
class FormFieldColumn extends StatelessWidget {
  const FormFieldColumn({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.formRowGap),
          children[i],
        ],
      ],
    );
  }
}

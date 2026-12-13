import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_divider/app_divider.dart';
import '../app_icon/app_icon.dart';
import '../app_radio/app_radio.dart';

export '../app_radio/app_radio.dart' show AppRadioTone;

/// Uma coluna do seletor (ex.: Locations / "Select your city").
class RentalPickerField {
  const RentalPickerField({
    required this.label,
    required this.hint,
    this.value,
    this.onTap,
  });

  final String label;
  final String hint;

  /// Valor escolhido; null mostra [hint].
  final String? value;
  final VoidCallback? onTap;
}

/// Padding lateral do painel: `regular` (Home, 48) ou `narrow` (Category, 24).
enum RentalPickerPanelSize { regular, narrow }

/// Painel Pick-Up / Drop-Off: radio com o rótulo e colunas separadas por
/// linha vertical.
class RentalPickerPanel extends StatelessWidget {
  const RentalPickerPanel({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    required this.fields,
    this.tone = AppRadioTone.primary,
    this.size = RentalPickerPanelSize.regular,
  });

  final String label;
  final bool selected;
  final VoidCallback? onSelected;
  final List<RentalPickerField> fields;
  final AppRadioTone tone;
  final RentalPickerPanelSize size;

  double get paddingHorizontal => size == RentalPickerPanelSize.regular
      ? AppSizes.pickerPaddingHorizontal
      : AppSizes.pickerPaddingHorizontalNarrow;

  static final labelStyle =
      AppTextStyles.body.bold.copyWith(color: AppColors.textPrimary);
  static final hintStyle =
      AppTextStyles.caption.medium.copyWith(color: AppColors.textSecondary);
  static final valueStyle =
      AppTextStyles.caption.medium.copyWith(color: AppColors.textPrimary);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: paddingHorizontal,
        vertical: AppSizes.pickerPaddingVertical,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppRadio(
            selected: selected,
            onSelected: onSelected,
            label: label,
            tone: tone,
          ),
          const SizedBox(height: AppSizes.pickerRadioGap),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < fields.length; i++) ...[
                  if (i > 0) ...[
                    const SizedBox(width: AppSizes.pickerColumnGap),
                    const AppDivider.vertical(),
                    const SizedBox(width: AppSizes.pickerColumnGap),
                  ],
                  Expanded(child: _Column(field: fields[i])),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Column extends StatelessWidget {
  const _Column({required this.field});

  final RentalPickerField field;

  @override
  Widget build(BuildContext context) {
    final value = field.value;
    return Semantics(
      button: true,
      enabled: field.onTap != null,
      label: field.label,
      value: value ?? field.hint,
      onTap: field.onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: field.onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(field.label, style: RentalPickerPanel.labelStyle),
            const SizedBox(height: AppSizes.pickerLabelGap),
            Row(
              children: [
                Expanded(
                  child: Text(
                    value ?? field.hint,
                    style: value == null
                        ? RentalPickerPanel.hintStyle
                        : RentalPickerPanel.valueStyle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const AppIcon(
                  AppIcons.arrowDown1Linear,
                  size: AppSizes.iconSm,
                  color: AppColors.textPrimary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

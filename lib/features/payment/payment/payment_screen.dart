import 'package:flutter/material.dart';

import '../../../design_system/components/app_layout/app_layout.dart';
import '../../../design_system/components/app_avatar/app_avatar.dart';
import '../../../design_system/components/app_button/app_button.dart';
import '../../../design_system/components/app_checkbox/app_checkbox.dart';
import '../../../design_system/components/app_footer/app_footer.dart';
import '../../../design_system/components/app_icon_button/app_icon_button.dart';
import '../../../design_system/components/app_note/app_note.dart';
import '../../../design_system/components/app_promo_code_field/app_promo_code_field.dart';
import '../../../design_system/components/app_radio/app_radio.dart';
import '../../../design_system/components/app_select_field/app_select_field.dart';
import '../../../design_system/components/app_text_field/app_text_field.dart';
import '../../../design_system/components/app_top_bar/app_top_bar.dart';
import '../../../design_system/components/form_section/form_section.dart';
import '../../../design_system/components/payment_method_tile/payment_method_tile.dart';
import '../../../design_system/components/price_row/price_row.dart';
import '../../../design_system/components/rental_summary_card/rental_summary_card.dart';
import '../../../design_system/tokens/app_tokens.dart';
import 'payment_mock.dart';

/// Payment web (1440): formulário em 4 etapas à esquerda e resumo do aluguel
/// à direita. Recebe os dados por parâmetro (mock nesta fase).
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key, required this.data, this.onLogo});

  /// Toque no logo (Home).
  final VoidCallback? onLogo;

  final PaymentData data;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentData get data => widget.data;

  late PaymentMethod _method = data.selectedMethod;
  late final List<bool> _agreements = [for (final _ in data.agreements) false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppMinWidth(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _topBar(),
              Padding(
                padding: const EdgeInsets.all(AppSizes.paymentMargin),
                child: _content(),
              ),
              AppFooter(
                description: data.footerDescription,
                columns: [
                  for (final column in data.footerColumns)
                    AppFooterColumn(
                      title: column.title,
                      links: [
                        for (final link in column.links)
                          AppFooterLink(link, onTap: () {}), // interacao-pendente (manifesto)
                      ],
                    ),
                ],
                copyright: data.copyright,
                legalLinks: [
                  for (final link in data.legalLinks)
                    AppFooterLink(link, onTap: () {}), // interacao-pendente (manifesto)
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _forms() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _billing(),
      const SizedBox(height: AppSizes.paymentSectionGap),
      _rental(),
      const SizedBox(height: AppSizes.paymentSectionGap),
      _payment(),
      const SizedBox(height: AppSizes.paymentSectionGap),
      _confirmation(),
    ],
  );

  /// Formulário e resumo lado a lado; abaixo de [AppBreakpoints.wide], o
  /// resumo vai para cima (mesma ordem do recorte mobile da Payment).
  Widget _content() => !AppLayout.isWide(context)
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _summary(),
            const SizedBox(height: AppSizes.paymentSectionGap),
            _forms(),
          ],
        )
      : Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: AppSizes.paymentMainFlex, child: _forms()),
            const SizedBox(width: AppSizes.paymentColumnGap),
            Expanded(flex: AppSizes.paymentSummaryFlex, child: _summary()),
          ],
        );

  Widget _topBar() => AppTopBar(
    onLogoTap: widget.onLogo,
    actions: [
      AppIconButton(
        key: const Key('payment-favorites'),
        icon: AppIcons.heartBold,
        semanticLabel: 'Favorites',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('payment-notifications'),
        icon: AppIcons.notificationBold,
        semanticLabel: 'Notifications',
        showBadge: true,
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('payment-settings'),
        icon: AppIcons.setting2Bold,
        semanticLabel: 'Settings',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppAvatar(
        key: const Key('payment-profile'),
        image: data.avatar,
        semanticLabel: 'Profile',
        onTap: () {}, // interacao-pendente (manifesto)
      ),
    ],
  );

  /// Campos 2 a 2 a partir de uma lista de widgets.
  Widget _grid(List<Widget> fields) => FormFieldColumn(
    children: [
      for (var i = 0; i < fields.length; i += 2)
        FormFieldRow(
          children: fields.sublist(i, (i + 2).clamp(0, fields.length)),
        ),
    ],
  );

  Widget _section(PaymentSection s, String id, Widget child) => FormSection(
    key: Key('payment-section-$id'),
    title: s.title,
    subtitle: s.subtitle,
    step: s.step,
    child: child,
  );

  Widget _billing() => _section(
    data.billing,
    'billing',
    _grid([
      for (final f in data.billingFields)
        AppTextField(
          key: Key('payment-billing-${f.label}'),
          label: f.label,
          hint: f.hint,
        ),
    ]),
  );

  Widget _rentalGroup(String id, String label, AppRadioTone tone) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: AppRadio(
          key: Key('payment-$id'),
          selected: true,
          onSelected: () {}, // interacao-pendente (manifesto)
          label: label,
          tone: tone,
        ),
      ),
      const SizedBox(height: AppSizes.formRowGap),
      _grid([
        for (final f in data.rentalFields)
          AppSelectField(
            key: Key('payment-$id-${f.label}'),
            label: f.label,
            hint: f.hint,
            onTap: () {}, // interacao-pendente (manifesto)
          ),
      ]),
    ],
  );

  Widget _rental() => _section(
    data.rental,
    'rental',
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _rentalGroup('pickUp', data.pickUpLabel, AppRadioTone.primary),
        const SizedBox(height: AppSizes.formGroupGap),
        _rentalGroup('dropOff', data.dropOffLabel, AppRadioTone.info),
      ],
    ),
  );

  Widget _payment() => _section(
    data.payment,
    'payment',
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < data.methods.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.paymentMethodGap),
          _methodTile(data.methods[i]),
        ],
      ],
    ),
  );

  Widget _methodTile(PaymentMethodOption m) => PaymentMethodTile(
    key: Key('payment-method-${m.method.name}'),
    label: m.label,
    selected: _method == m.method,
    onSelected: () => setState(() => _method = m.method),
    trailing: Image(image: m.logo),
    child: m.method == PaymentMethod.creditCard
        ? _grid([
            for (final f in data.cardFields)
              AppTextField(
                key: Key('payment-card-${f.label}'),
                label: f.label,
                hint: f.hint,
                background: AppFieldBackground.surface,
              ),
          ])
        : null,
  );

  Widget _confirmation() => _section(
    data.confirmation,
    'confirmation',
    Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < data.agreements.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.paymentMethodGap),
          AppCheckboxTile(
            key: Key('payment-agreement-$i'),
            value: _agreements[i],
            onChanged: (v) => setState(() => _agreements[i] = v),
            label: data.agreements[i],
          ),
        ],
        const SizedBox(height: AppSizes.paymentButtonGap),
        Align(
          alignment: Alignment.centerLeft,
          child: AppButton(
            key: const Key('payment-rent'),
            label: data.rentLabel,
            size: AppButtonSize.large,
            onPressed: () {}, // interacao-pendente (manifesto)
          ),
        ),
        const SizedBox(height: AppSizes.paymentButtonGap),
        AppNote(
          icon: AppIcons.shieldTickLinear,
          title: data.safeTitle,
          text: data.safeText,
        ),
      ],
    ),
  );

  Widget _summary() => RentalSummaryCard(
    key: const Key('payment-summary'),
    title: data.summaryTitle,
    subtitle: data.summarySubtitle,
    photo: data.carPhoto,
    carName: data.carName,
    rating: data.rating,
    reviewsLabel: data.reviewsLabel,
    rows: [
      for (final (label, value) in data.priceRows)
        PriceRow(label: label, value: value),
    ],
    promoCode: AppPromoCodeField(
      key: const Key('payment-promo'),
      hint: data.promoHint,
      actionLabel: data.promoAction,
      onApply: (_) {}, // interacao-pendente (manifesto)
    ),
    total: PriceRow.total(
      label: data.totalLabel,
      caption: data.totalCaption,
      value: data.total,
    ),
  );
}

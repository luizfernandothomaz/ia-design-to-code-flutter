import 'package:flutter/material.dart';

import '../../../design_system/components/app_layout/app_layout.dart';
import '../../../design_system/components/app_avatar/app_avatar.dart';
import '../../../design_system/components/app_card/app_card.dart';
import '../../../design_system/components/app_divider/app_divider.dart';
import '../../../design_system/components/app_icon_button/app_icon_button.dart';
import '../../../design_system/components/app_link/app_link.dart';
import '../../../design_system/components/app_radio/app_radio.dart';
import '../../../design_system/components/app_search_field/app_search_field.dart';
import '../../../design_system/components/app_top_bar/app_top_bar.dart';
import '../../../design_system/components/card_title_bar/card_title_bar.dart';
import '../../../design_system/components/donut_chart/donut_chart.dart';
import '../../../design_system/components/inline_select/inline_select.dart';
import '../../../design_system/components/price_row/price_row.dart';
import '../../../design_system/components/rental_details_card/rental_details_card.dart';
import '../../../design_system/components/side_nav/app_side_nav.dart';
import '../../../design_system/components/theme_toggle/app_theme_toggle.dart';
import '../../../design_system/components/transaction_item/transaction_item.dart';
import '../../../design_system/tokens/app_tokens.dart';
import 'dashboard_mock.dart';

/// Dashboard Admin web (1440 × 1024): menu lateral, detalhes do aluguel,
/// gráfico dos carros mais alugados e transações recentes. Recebe os dados
/// por parâmetro (mock nesta fase).
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, required this.data, this.onLogo});

  /// Toque no logo (Home).
  final VoidCallback? onLogo;

  final DashboardData data;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardData get data => widget.data;

  late String _selected = data.selectedNav;
  late bool _isDark = data.isDark;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppMinWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _topBar(),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _sideNav(),
                  Expanded(
                    // Os cards ocupam pelo menos a altura visível (como na
                    // imagem) e crescem com o conteúdo, com rolagem.
                    child: LayoutBuilder(
                      builder: (context, constraints) => SingleChildScrollView(
                        padding: const EdgeInsets.all(AppSizes.dashboardMargin),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight:
                                constraints.maxHeight -
                                2 * AppSizes.dashboardMargin,
                          ),
                          child: IntrinsicHeight(child: _content()),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Duas colunas até a base; abaixo de [AppBreakpoints.wide], empilhadas.
  Widget _content() => !AppLayout.isWide(context)
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _details(expand: false),
            const SizedBox(height: AppSizes.dashboardCardGap),
            _chart(),
            const SizedBox(height: AppSizes.dashboardCardGap),
            _transactions(),
          ],
        )
      : Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: _details()),
            const SizedBox(width: AppSizes.dashboardColumnGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _chart(),
                  const SizedBox(height: AppSizes.dashboardCardGap),
                  Expanded(child: _transactions()),
                ],
              ),
            ),
          ],
        );

  Widget _topBar() => AppTopBar(
    onLogoTap: widget.onLogo,
    search: AppSearchField(
      key: const Key('dashboard-search'),
      hint: data.searchHint,
      onFilter: () {}, // interacao-pendente (manifesto)
    ),
    actions: [
      AppIconButton(
        key: const Key('dashboard-favorites'),
        icon: AppIcons.heartBold,
        semanticLabel: 'Favorites',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('dashboard-notifications'),
        icon: AppIcons.notificationBold,
        semanticLabel: 'Notifications',
        showBadge: true,
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppIconButton(
        key: const Key('dashboard-settings'),
        icon: AppIcons.setting2Bold,
        semanticLabel: 'Settings',
        onPressed: () {}, // interacao-pendente (manifesto)
      ),
      AppAvatar(
        key: const Key('dashboard-profile'),
        image: data.avatar,
        semanticLabel: 'Profile',
        onTap: () {}, // interacao-pendente (manifesto)
      ),
    ],
  );

  Widget _navItem(DashboardNavItem item) => AppSideNavItem(
    key: Key('dashboard-nav-${item.id}'),
    icon: item.icon,
    label: item.label,
    selected: _selected == item.id,
    onTap: item.id == data.darkModeId
        ? null
        : () => setState(() => _selected = item.id),
    trailing: item.id == data.darkModeId
        ? AppThemeToggle(
            key: const Key('dashboard-theme'),
            isDark: _isDark,
            onChanged: (v) => setState(() => _isDark = v),
          )
        : null,
  );

  Widget _sideNav() => AppSideNav(
    sections: [
      AppSideNavSection(
        title: data.mainMenuTitle,
        items: [for (final item in data.mainMenu) _navItem(item)],
      ),
      AppSideNavSection(
        title: data.preferencesTitle,
        items: [for (final item in data.preferences) _navItem(item)],
      ),
    ],
    footer: _navItem(data.logout),
  );

  Widget _group(DashboardRentalGroup g, AppRadioTone tone) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Align(
        alignment: Alignment.centerLeft,
        child: AppRadio(
          key: Key('dashboard-${g.id}'),
          selected: true,
          onSelected: () {}, // interacao-pendente (manifesto)
          label: g.label,
          tone: tone,
        ),
      ),
      const SizedBox(height: AppSizes.rentalDetailsRadioGap),
      InlineSelectRow(
        children: [
          for (final f in g.fields)
            InlineSelect(
              key: Key('dashboard-${g.id}-${f.label}'),
              label: f.label,
              value: f.value,
              onTap: () {}, // interacao-pendente (manifesto)
            ),
        ],
      ),
    ],
  );

  Widget _details({bool expand = true}) => RentalDetailsCard(
    key: const Key('dashboard-details'),
    title: data.detailsTitle,
    map: data.map,
    photo: data.carPhoto,
    carName: data.carName,
    carType: data.carType,
    code: data.code,
    expand: expand,
    groups: [
      for (var i = 0; i < data.groups.length; i++)
        _group(
          data.groups[i],
          i == 0 ? AppRadioTone.primary : AppRadioTone.info,
        ),
    ],
    total: PriceRow.total(
      label: data.totalLabel,
      caption: data.totalCaption,
      value: data.total,
    ),
  );

  Widget _chart() => AppCard(
    key: const Key('dashboard-chart'),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CardTitleBar(
          title: data.chartTitle,
          trailing: Semantics(
            button: true,
            label: 'More',
            child: GestureDetector(
              key: const Key('dashboard-chart-more'),
              onTap: () {}, // interacao-pendente (manifesto)
              child: const AppIcon(AppIcons.moreLinear),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.dashboardTitleGap),
        Row(
          children: [
            DonutChart(
              segments: [
                for (var i = 0; i < data.chartItems.length; i++)
                  DonutSegment(
                    value: data.chartItems[i].value,
                    color:
                        AppColors.chartSeries[i % AppColors.chartSeries.length],
                  ),
              ],
              centerValue: data.chartTotal,
              centerLabel: data.chartCaption,
            ),
            const SizedBox(width: AppSizes.donutLegendGap),
            Expanded(
              child: SizedBox(
                height: AppSizes.donutSize,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 0; i < data.chartItems.length; i++)
                      ChartLegendItem(
                        color: AppColors
                            .chartSeries[i % AppColors.chartSeries.length],
                        label: data.chartItems[i].label,
                        value: data.chartItems[i].display,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _transactions() => AppCard(
    key: const Key('dashboard-transactions'),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CardTitleBar(
          title: data.transactionsTitle,
          trailing: AppLink(
            key: const Key('dashboard-view-all'),
            label: data.viewAllLabel,
            small: true,
            onTap: () {}, // interacao-pendente (manifesto)
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        for (var i = 0; i < data.transactions.length; i++) ...[
          if (i > 0) const AppDivider(),
          TransactionItem(
            key: Key('dashboard-transaction-$i'),
            photo: data.transactions[i].photo,
            name: data.transactions[i].name,
            type: data.transactions[i].type,
            date: data.transactions[i].date,
            price: data.transactions[i].price,
          ),
        ],
      ],
    ),
  );
}

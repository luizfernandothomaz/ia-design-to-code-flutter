import 'package:flutter/widgets.dart';

import '../../../design_system/components/app_icon/app_icon.dart';

// Dados mockados da Dashboard Admin web
// (design/telas/car-rent-web/HF - Dashboard Admin Car Rent (1).png).
// Mapa, fotos dos carros e avatar são recortes provisórios do PNG 2x, até o
// designer exportar os assets.

const _imageScale = 2.0;

ImageProvider _mockImage(String name) =>
    ExactAssetImage('assets/mock/dashboard/$name.png', scale: _imageScale);

class DashboardNavItem {
  const DashboardNavItem(this.id, this.icon, this.label);

  final String id;
  final AppIcons icon;
  final String label;
}

class DashboardSelect {
  const DashboardSelect(this.label, this.value);

  final String label;
  final String value;
}

class DashboardRentalGroup {
  const DashboardRentalGroup(this.id, this.label, this.fields);

  final String id;
  final String label;

  /// Locations, Date, Time.
  final List<DashboardSelect> fields;
}

class DashboardChartItem {
  const DashboardChartItem(this.label, this.value, this.display);

  final String label;
  final double value;

  /// Ex.: "17,439".
  final String display;
}

class DashboardTransaction {
  const DashboardTransaction(
    this.photo,
    this.name,
    this.type,
    this.date,
    this.price,
  );

  final ImageProvider photo;
  final String name;
  final String type;
  final String date;
  final String price;
}

class DashboardData {
  const DashboardData({
    required this.searchHint,
    required this.avatar,
    required this.mainMenuTitle,
    required this.mainMenu,
    required this.preferencesTitle,
    required this.preferences,
    required this.darkModeId,
    required this.logout,
    required this.selectedNav,
    required this.isDark,
    required this.detailsTitle,
    required this.map,
    required this.carPhoto,
    required this.carName,
    required this.carType,
    required this.code,
    required this.groups,
    required this.totalLabel,
    required this.totalCaption,
    required this.total,
    required this.chartTitle,
    required this.chartTotal,
    required this.chartCaption,
    required this.chartItems,
    required this.transactionsTitle,
    required this.viewAllLabel,
    required this.transactions,
  });

  final String searchHint;
  final ImageProvider avatar;
  final String mainMenuTitle;
  final List<DashboardNavItem> mainMenu;
  final String preferencesTitle;
  final List<DashboardNavItem> preferences;

  /// Item de [preferences] que mostra o alternador de tema.
  final String darkModeId;
  final DashboardNavItem logout;
  final String selectedNav;
  final bool isDark;
  final String detailsTitle;
  final ImageProvider map;
  final ImageProvider carPhoto;
  final String carName;
  final String carType;
  final String code;
  final List<DashboardRentalGroup> groups;
  final String totalLabel;
  final String totalCaption;
  final String total;
  final String chartTitle;
  final String chartTotal;
  final String chartCaption;
  final List<DashboardChartItem> chartItems;
  final String transactionsTitle;
  final String viewAllLabel;
  final List<DashboardTransaction> transactions;
}

/// Estado padrão: igual à imagem (Dashboard selecionado, tema claro).
final dashboardMock = DashboardData(
  searchHint: 'Search something here',
  avatar: _mockImage('avatar'),
  mainMenuTitle: 'Main Menu',
  mainMenu: const [
    DashboardNavItem('dashboard', AppIcons.home2Bold, 'Dashboard'),
    DashboardNavItem('carRent', AppIcons.carLinear, 'Car Rent'),
    DashboardNavItem('insight', AppIcons.chart1Linear, 'Insight'),
    DashboardNavItem(
      'reimburse',
      AppIcons.emptyWalletChangeLinear,
      'Reimburse',
    ),
    DashboardNavItem('inbox', AppIcons.messageLinear, 'Inbox'),
    DashboardNavItem('calender', AppIcons.calendarLinear, 'Calender'),
  ],
  preferencesTitle: 'Preferences',
  preferences: const [
    DashboardNavItem('settings', AppIcons.settingLinear, 'Settings'),
    DashboardNavItem('help', AppIcons.infoCircleLinear, 'Help & Center'),
    DashboardNavItem('darkMode', AppIcons.briefcaseLinear, 'Dark Mode'),
  ],
  darkModeId: 'darkMode',
  logout: const DashboardNavItem('logout', AppIcons.logoutLinear, 'Log Out'),
  selectedNav: 'dashboard',
  isDark: false,
  detailsTitle: 'Details Rental',
  map: _mockImage('map'),
  carPhoto: _mockImage('car'),
  carName: 'Nissan GT - R',
  carType: 'Sport Car',
  code: '#9761',
  groups: const [
    DashboardRentalGroup('pickUp', 'Pick - Up', [
      DashboardSelect('Locations', 'Kota Semarang'),
      DashboardSelect('Date', '20 July 2022'),
      DashboardSelect('Time', '07.00'),
    ]),
    DashboardRentalGroup('dropOff', 'Drop - Off', [
      DashboardSelect('Locations', 'Kota Semarang'),
      DashboardSelect('Date', '21 July 2022'),
      DashboardSelect('Time', '01.00'),
    ]),
  ],
  totalLabel: 'Total Rental Price',
  totalCaption: 'Overall price and includes rental discount',
  total: r'$80.00',
  chartTitle: 'Top 5 Car Rental',
  chartTotal: '72,030',
  chartCaption: 'Rental Car',
  chartItems: const [
    DashboardChartItem('Sport Car', 17439, '17,439'),
    DashboardChartItem('SUV', 9478, '9,478'),
    DashboardChartItem('Coupe', 18197, '18,197'),
    DashboardChartItem('Hatchback', 12510, '12,510'),
    DashboardChartItem('MPV', 14406, '14,406'),
  ],
  transactionsTitle: 'Recent Transaction',
  viewAllLabel: 'View All',
  transactions: [
    DashboardTransaction(
      _mockImage('transaction_1'),
      'Nissan GT - R',
      'Sport Car',
      '20 July',
      r'$80.00',
    ),
    DashboardTransaction(
      _mockImage('transaction_2'),
      'Koegnigsegg',
      'Sport Car',
      '19 July',
      r'$99.00',
    ),
    DashboardTransaction(
      _mockImage('transaction_3'),
      'Rolls - Royce',
      'Sport Car',
      '18 July',
      r'$96.00',
    ),
    DashboardTransaction(
      _mockImage('transaction_4'),
      'CR - V',
      'SUV',
      '17 July',
      r'$80.00',
    ),
  ],
);

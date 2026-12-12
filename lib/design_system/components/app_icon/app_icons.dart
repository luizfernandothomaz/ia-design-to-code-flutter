/// Catálogo fechado dos ícones do design system (Vuesax, extraídos do Figma).
///
/// Cada valor aponta para `assets/icons/<arquivo>.svg`. Para incluir um ícone novo:
/// extraia com `scripts/extrair_icones_vuesax.py`, adicione o valor aqui e
/// regenere o golden de `test/design_system/components/app_icon/`.
enum AppIcons {
  // Card de carro / catálogo
  heartBold('heart-bold'),
  heartLinear('heart-linear'),
  gasStationBold('gas-station-bold'),
  profile2UserBold('profile-2user-bold'),
  starBold('star-bold'),
  starLinear('star-linear'),

  // Busca, filtro e reserva
  searchNormalLinear('search-normal-linear'),
  setting4Linear('setting-4-linear'),
  arrow3Linear('arrow-3-linear'),
  arrowDown1Linear('arrow-down-1-linear'),

  // Header web
  notificationBold('notification-bold'),
  setting2Bold('setting-2-bold'),

  // Sidebar do dashboard
  home2Bold('home-2-bold'),
  carLinear('car-linear'),
  chart1Linear('chart-1-linear'),
  emptyWalletChangeLinear('empty-wallet-change-linear'),
  messageLinear('message-linear'),
  calendarLinear('calendar-linear'),
  settingLinear('setting-linear'),
  infoCircleLinear('info-circle-linear'),
  briefcaseLinear('briefcase-linear'),
  sunBold('sun-bold'),
  moonLinear('moon-linear'),
  logoutLinear('logout-linear'),
  moreLinear('more-linear'),

  // Pagamento
  shieldTickLinear('shield-tick-linear');

  const AppIcons(this.fileName);

  final String fileName;

  String get assetPath => 'assets/icons/$fileName.svg';
}

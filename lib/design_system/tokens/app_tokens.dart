// Espelho de design/estilos/tokens.json. Não edite um sem o outro:
// test/design_system/tokens/app_tokens_test.dart compara os dois.
import 'package:flutter/widgets.dart';

/// Paletas completas do Figma (Color Styles). Prefira [AppColors] nas telas.
abstract final class AppPalette {
  static const white = Color(0xFFFFFFFF);

  static const primary100 = Color(0xFFD6E4FD);
  static const primary200 = Color(0xFFAEC8FC);
  static const primary300 = Color(0xFF85A8F8);
  static const primary400 = Color(0xFF658DF1);
  static const primary500 = Color(0xFF3563E9);
  static const primary600 = Color(0xFF264BC8);
  static const primary700 = Color(0xFF1A37A7);
  static const primary800 = Color(0xFF102587);
  static const primary900 = Color(0xFF0A196F);

  static const secondary100 = Color(0xFFE0E9F4);
  static const secondary200 = Color(0xFFC3D4E9);
  static const secondary300 = Color(0xFF90A3BF);
  static const secondary400 = Color(0xFF596780);
  static const secondary500 = Color(0xFF1A202C);
  static const secondary600 = Color(0xFF131825);
  static const secondary700 = Color(0xFF0D121F);
  static const secondary800 = Color(0xFF080C19);
  static const secondary900 = Color(0xFF040815);

  static const success100 = Color(0xFFF5FCD2);
  static const success200 = Color(0xFFE8FAA6);
  static const success300 = Color(0xFFD3F178);
  static const success400 = Color(0xFFBCE455);
  static const success500 = Color(0xFF9CD323);
  static const success600 = Color(0xFF7FB519);
  static const success700 = Color(0xFF659711);
  static const success800 = Color(0xFF4C7A0B);
  static const success900 = Color(0xFF3B6506);

  static const error100 = Color(0xFFFFE7D3);
  static const error200 = Color(0xFFFFC8A6);
  static const error300 = Color(0xFFFFA37A);
  static const error400 = Color(0xFFFF7F59);
  static const error500 = Color(0xFFFF4423);
  static const error600 = Color(0xFFDB2719);
  static const error700 = Color(0xFFB71112);
  static const error800 = Color(0xFF930B16);
  static const error900 = Color(0xFF7A0619);

  static const warning100 = Color(0xFFFFF8D7);
  static const warning200 = Color(0xFFFFEFB0);
  static const warning300 = Color(0xFFFFE488);
  static const warning400 = Color(0xFFFFD96B);
  static const warning500 = Color(0xFFFFC73A);
  static const warning600 = Color(0xFFDBA32A);
  static const warning700 = Color(0xFFB7821D);
  static const warning800 = Color(0xFF936312);
  static const warning900 = Color(0xFF7A4D0B);

  static const info100 = Color(0xFFDCF3FF);
  static const info200 = Color(0xFFBAE5FF);
  static const info300 = Color(0xFF98D3FF);
  static const info400 = Color(0xFF7EC2FF);
  static const info500 = Color(0xFF54A6FF);
  static const info600 = Color(0xFF3D81DB);
  static const info700 = Color(0xFF2A60B7);
  static const info800 = Color(0xFF1A4393);
  static const info900 = Color(0xFF102E7A);

  /// Fora das paletas do Figma (fundo de campos/telas). Aprovado em 2026-12-12.
  static const surfaceMuted = Color(0xFFF6F7F9);
}

/// Cores semânticas: é isto que telas e componentes usam.
abstract final class AppColors {
  static const primary = AppPalette.primary500;
  static const primaryPressed = AppPalette.primary700;
  static const primaryDisabled = AppPalette.primary200;
  static const primarySoft = AppPalette.primary100;
  static const onPrimary = AppPalette.white;

  static const background = AppPalette.surfaceMuted;
  static const surface = AppPalette.white;
  static const surfaceMuted = AppPalette.surfaceMuted;
  static const surfacePressed = AppPalette.primary100;

  static const textPrimary = AppPalette.secondary500;
  static const textSecondary = AppPalette.secondary300;
  static const textMuted = AppPalette.secondary400;
  static const placeholder = AppPalette.secondary300;
  static const textDisabled = AppPalette.secondary200;

  static const border = AppPalette.secondary300;
  static const borderHover = AppPalette.secondary400;
  static const borderSubtle = AppPalette.primary100;
  static const divider = AppPalette.secondary100;
  static const focusRing = AppPalette.primary100;

  static const success = AppPalette.success500;
  static const error = AppPalette.error500;
  static const warning = AppPalette.warning500;
  static const info = AppPalette.info500;
  static const infoPressed = AppPalette.info700;
  static const infoDisabled = AppPalette.info200;
  static const infoSoft = AppPalette.info100;

  static const favorite = AppPalette.error500;
  static const rating = AppPalette.warning500;

  /// Séries de gráfico (donut da Dashboard), da mais escura à mais clara.
  static const chartSeries = [
    AppPalette.info800,
    AppPalette.info700,
    AppPalette.info500,
    AppPalette.info300,
    AppPalette.info200,
  ];
}

abstract final class AppFontWeights {
  static const regular = FontWeight.w400;
  static const medium = FontWeight.w500;
  static const semibold = FontWeight.w600;
  static const bold = FontWeight.w700;
}

/// Um estilo do Figma nos 4 pesos (Regular, Medium, Semibold, Bold).
class AppTextStyleSet {
  const AppTextStyleSet({
    required this.fontSize,
    this.height,
    this.letterSpacing,
  });

  static const fontFamily = 'PlusJakartaSans';

  final double fontSize;

  /// null = "Auto" no Figma (altura natural da fonte).
  final double? height;

  /// Espaçamento entre letras (pt); null = o da fonte.
  final double? letterSpacing;

  TextStyle _weight(FontWeight weight) => TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        height: height,
        letterSpacing: letterSpacing,
        fontWeight: weight,
      );

  TextStyle get regular => _weight(AppFontWeights.regular);
  TextStyle get medium => _weight(AppFontWeights.medium);
  TextStyle get semibold => _weight(AppFontWeights.semibold);
  TextStyle get bold => _weight(AppFontWeights.bold);
}

/// Uso: `AppTextStyles.body.semibold`.
abstract final class AppTextStyles {
  static const display = AppTextStyleSet(fontSize: 72, height: 1.1);
  static const h1 = AppTextStyleSet(fontSize: 40, height: 1.2);
  static const h2 = AppTextStyleSet(fontSize: 36, height: 1.2);
  static const h3 = AppTextStyleSet(fontSize: 32, height: 1.4);
  static const h4 = AppTextStyleSet(fontSize: 24, height: 1.2);
  static const h5 = AppTextStyleSet(fontSize: 20, height: 1.4);
  static const title = AppTextStyleSet(fontSize: 18, height: 1.4);
  static const body = AppTextStyleSet(fontSize: 16, height: 1.4);
  static const bodySmall = AppTextStyleSet(fontSize: 14, height: 1.4);
  static const caption = AppTextStyleSet(fontSize: 12);

  /// Rótulo em maiúsculas (TYPE, CAPACITY). O texto deve vir em maiúsculas.
  static const overline = AppTextStyleSet(fontSize: 12, letterSpacing: 2);
}

abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double huge = 48;
}

abstract final class AppRadius {
  static const double button = 4;
  static const double card = 10;
  static const double input = 10;
  static const double full = 999;

  static const buttonAll = BorderRadius.all(Radius.circular(button));
  static const cardAll = BorderRadius.all(Radius.circular(card));
  static const inputAll = BorderRadius.all(Radius.circular(input));
  static const fullAll = BorderRadius.all(Radius.circular(full));
}

/// Medidas fixas de componentes (não são espaçamentos).
/// Larguras da janela que mudam o layout (ver tokens.json, breakpoints).
abstract final class AppBreakpoints {
  /// Limite reservado para o layout compact (mobile), ainda sem frames.
  static const double mobile = 768;

  /// Abaixo disso a tela web mantém esta largura e rola na horizontal.
  static const double minimum = 1024;

  /// A partir disso, colunas lado a lado; abaixo, empilhadas.
  static const double wide = 1280;
}

abstract final class AppSizes {
  static const double buttonHeightSmall = 28;
  static const double buttonHeightMedium = 36;
  static const double buttonHeightLarge = 52;
  static const double buttonHeightCard = 44;
  static const double buttonPaddingHorizontalSmall = AppSpacing.md;
  static const double buttonPaddingHorizontalMedium = AppSpacing.md;
  static const double buttonPaddingHorizontalLarge = AppSpacing.xl;
  static const double buttonPaddingHorizontalCard = AppSpacing.lg;
  static const double buttonIconGap = AppSpacing.xs;
  static const double focusBorderWidth = 1;

  /// Caixa do ícone. Sm: seta de campos, specs do card mobile;
  /// Md: estrelas, coração do card mobile; Lg: padrão.
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;

  static const double inputHeight = 56;
  static const double inputPaddingHorizontal = AppSpacing.xxl;
  static const double inputPaddingHorizontalCompact = AppSpacing.xl;
  static const double selectPaddingRight = AppSpacing.xl;
  static const double inputLabelGap = AppSpacing.md;

  static const double radioSize = iconSm;
  static const double radioDotSize = AppSpacing.xs;
  static const double radioLabelGap = AppSpacing.xs;
  static const double controlBorderWidth = 1;

  static const double checkboxSize = iconMd;
  static const double checkboxSizeCompact = iconSm;
  static const double checkboxTilePaddingHorizontal = AppSpacing.xxl;
  static const double checkboxTilePaddingHorizontalCompact = AppSpacing.md;
  static const double checkboxTilePaddingVertical = AppSpacing.md;
  static const double checkboxTileGap = AppSpacing.xl;
  static const double checkboxTileGapCompact = AppSpacing.md;
  static const double cardPadding = AppSpacing.xl;
  static const double cardPaddingCompact = AppSpacing.md;

  /// Card de carro: alturas medidas (web 304x388; carrossel mobile 240x286;
  /// lista mobile 327x240). A imagem ocupa o espaço que sobra.
  static const double carCardHeight = 388;

  /// Largura mínima do card vertical na grade (medida na Home web).
  static const double carCardMinWidth = 304;
  static const double carCardHeightCompact = 286;
  static const double carCardHeightHorizontal = 240;
  static const double carCardFooterGap = AppSpacing.xl;
  static const double carCardHeaderGapHorizontal = AppSpacing.sm;
  static const double favoriteSize = iconLg;
  static const double favoriteSizeCompact = iconMd;

  static const double carSpecIconSize = iconLg;
  static const double carSpecIconSizeCompact = iconSm;
  static const double carSpecGap = AppSpacing.xxs;
  static const double carSpecStackGap = AppSpacing.sm;

  static const double ratingStarSize = iconMd;
  static const double ratingStarSizeCompact = iconSm;
  static const double ratingStarGap = AppSpacing.xxs;

  static const double pricePeriodGap = AppSpacing.xxs;

  /// Tile de método de pagamento (fechado web = altura do campo).
  static const double paymentTileHeight = inputHeight;
  static const double paymentTilePadding = AppSpacing.xl;
  static const double paymentTilePaddingCompact = AppSpacing.md;
  static const double paymentTileRadioGap = AppSpacing.xs;
  static const double paymentTileContentGap = AppSpacing.xxl;
  static const double paymentTileContentGapCompact = AppSpacing.lg;

  static const double dividerThickness = 1;

  /// Barra do topo (web): 124 = padding vertical 40 + controles 44.
  static const double topBarControlSize = 44;
  static const double topBarPaddingVertical = AppSpacing.xxxl;
  static const double topBarPaddingHorizontal = AppSpacing.huge;
  static const double topBarLogoGap = AppSpacing.huge;
  static const double topBarActionGap = AppSpacing.lg;
  static const double searchHeight = topBarControlSize;
  static const double searchPaddingHorizontal = AppSpacing.lg;
  static const double searchIconGap = AppSpacing.lg;
  static const double iconButtonSize = topBarControlSize;
  static const double badgeSize = AppSpacing.sm;
  static const double avatarSize = topBarControlSize;
  static const double avatarSizeLarge = 56;

  static const double bannerPadding = AppSpacing.xl;
  static const double bannerTitleGap = AppSpacing.md;
  static const double bannerButtonGap = AppSpacing.lg;

  static const double pickerPaddingVertical = AppSpacing.xl;
  static const double pickerPaddingHorizontal = AppSpacing.huge;
  static const double pickerRadioGap = AppSpacing.md;
  static const double pickerColumnGap = AppSpacing.xl;
  static const double pickerLabelGap = AppSpacing.xs;
  static const double pickerSwapGap = AppSpacing.huge;
  static const double pickerPaddingHorizontalNarrow = AppSpacing.xl;
  static const double pickerOverlapGap = AppSpacing.xxxl;

  static const double footerPadding = AppSpacing.huge;
  static const double footerLogoGap = AppSpacing.md;
  static const double footerTitleGap = AppSpacing.xxxl;
  static const double footerLinkGap = AppSpacing.xl;
  static const double footerColumnGap = AppSpacing.huge;
  static const double footerDividerGap = AppSpacing.huge;
  static const double footerBottomGap = AppSpacing.xxxl;
  static const double footerLegalGap = AppSpacing.huge;

  /// Página web (Home): margem e ritmo vertical.
  static const double pageMargin = AppSpacing.huge;
  static const double pageSectionGap = AppSpacing.xxl;
  static const double pageTitleGapBefore = AppSpacing.huge;
  static const double pageTitleGapAfter = AppSpacing.xxl;
  static const double pageGridGap = AppSpacing.xxl;
  static const double pageTitleInset = AppSpacing.lg;
  static const double pageFooterGap = AppSpacing.huge;

  // Barra lateral de filtros (Category web).
  static const double filterSidebarWidth = 360;
  static const double filterPadding = AppSpacing.xxl;
  static const double filterGroupGap = AppSpacing.huge;
  static const double filterTitleGap = AppSpacing.xl;
  static const double filterOptionGap = AppSpacing.xl;
  static const double filterCheckboxGap = AppSpacing.sm;
  static const double filterValueGap = AppSpacing.sm;

  // Slider.
  static const double sliderTrackHeight = AppSpacing.sm;
  static const double sliderThumbSize = iconSm;
  static const double sliderThumbRing = AppSpacing.xxs;

  // Página Category web.
  static const double categoryPadding = AppSpacing.xxl;
  static const int categoryColumns = 3;
  static const double categorySectionGap = AppSpacing.xxl;
  static const double categoryGridGap = AppSpacing.xxl;
  static const double categoryFooterGap = AppSpacing.huge;

  // Galeria (Detail web).
  static const double galleryImageHeight = 360;
  static const double galleryThumbnailHeight = 124;
  static const double galleryThumbnailGap = AppSpacing.xl;
  static const double gallerySelectionBorder = 2;
  static const double gallerySelectionPadding = AppSpacing.xs;

  // Painel do carro (Detail web).
  static const double carDetailPadding = AppSpacing.xl;
  static const double carDetailNameGap = AppSpacing.xxs;
  static const double carDetailRatingGap = AppSpacing.xs;
  static const double carDetailDescriptionGap = AppSpacing.xxl;
  static const double carDetailSpecsGap = AppSpacing.xxl;
  static const double carDetailSpecRowGap = AppSpacing.md;
  static const double carDetailSpecColumnGap = AppSpacing.xxxl;

  // Reviews (Detail web).
  static const double reviewsPadding = AppSpacing.xl;
  static const double reviewsTitleBadgeGap = AppSpacing.sm;
  static const double reviewsHeaderGap = AppSpacing.xxl;
  static const double reviewsItemGap = AppSpacing.xl;
  static const double reviewAvatarGap = AppSpacing.md;
  static const double reviewTextGap = AppSpacing.md;
  static const double reviewsShowAllGap = AppSpacing.xl;

  // Selo de contagem.
  static const double countBadgeHeight = 28;
  static const double countBadgePaddingHorizontal = AppSpacing.md;

  // Página Detail web.
  static const double detailSectionGap = AppSpacing.xxl;
  static const double detailTitleGapBefore = AppSpacing.xxxl;
  static const double detailTitleGapAfter = AppSpacing.xl;
  static const double detailTitleInset = AppSpacing.xl;
  static const int detailColumns = 3;

  // Seções de formulário (Payment web).
  static const double formSectionHeaderGap = AppSpacing.xxl;
  static const double formRowGap = AppSpacing.xl;
  static const double formColumnGap = AppSpacing.xxl;
  static const double formGroupGap = AppSpacing.xxxl;

  // Resumo do aluguel (Payment web).
  static const double rentalSummaryPhotoHeight = galleryThumbnailHeight;
  static const double rentalSummaryHeaderGap = AppSpacing.xxl;
  static const double rentalSummaryPhotoGap = AppSpacing.xxxl;
  static const double rentalSummaryNameGap = AppSpacing.xxs;
  static const double rentalSummaryDividerGap = AppSpacing.xxl;
  static const double rentalSummaryRowGap = AppSpacing.lg;
  static const double rentalSummaryPromoGap = AppSpacing.xxl;
  static const double rentalSummaryTotalGap = AppSpacing.xxl;

  // Nota (ícone + título + texto).
  static const double noteIconSize = iconLg;
  static const double noteIconGap = AppSpacing.md;
  static const double noteTitleGap = AppSpacing.xs;

  // Página Payment web.
  static const double paymentMargin = AppSpacing.xxl;
  static const double paymentColumnGap = AppSpacing.xxl;
  static const int paymentMainFlex = 7;
  static const int paymentSummaryFlex = 4;
  static const double paymentSectionGap = AppSpacing.xxl;
  static const double paymentMethodGap = AppSpacing.xl;
  static const double paymentButtonGap = AppSpacing.xxl;

  // Menu lateral (Dashboard Admin web).
  static const double sideNavWidth = 286;
  static const double sideNavPaddingHorizontal = AppSpacing.md;
  static const double sideNavPaddingTop = AppSpacing.xxxl;
  static const double sideNavPaddingBottom = AppSpacing.xxl;
  static const double sideNavItemHeight = 56;
  static const double sideNavItemPadding = AppSpacing.md;
  static const double sideNavIconGap = AppSpacing.sm;
  static const double sideNavItemGap = AppSpacing.xxs;
  static const double sideNavTitleGap = AppSpacing.xl;
  static const double sideNavSectionGap = AppSpacing.xxxl;

  // Alternador de tema (sol/lua).
  static const double themeToggleKnobSize = 28;
  static const double themeTogglePadding = AppSpacing.xxs;

  // Gráfico donut.
  static const double donutSize = 220;
  static const double donutThickness = 22;
  static const double donutSegmentGap = AppSpacing.xs;
  static const double chartLegendDotSize = 12;
  static const double chartLegendDotGap = AppSpacing.md;
  static const double donutLegendGap = AppSpacing.xl;

  // Linha de transação.
  static const double transactionPhotoWidth = 120;
  static const double transactionPhotoGap = AppSpacing.xl;
  static const double transactionPaddingVertical = AppSpacing.xl;
  static const double transactionTextGap = AppSpacing.xs;

  // Card de detalhes do aluguel (Dashboard).
  static const double rentalDetailsMapHeight = 272;
  static const double rentalDetailsPhotoHeight = 72;
  static const double rentalDetailsTitleGap = AppSpacing.lg;
  static const double rentalDetailsMapGap = AppSpacing.xxl;
  static const double rentalDetailsPhotoGap = AppSpacing.xl;
  static const double rentalDetailsNameGap = AppSpacing.xs;
  static const double rentalDetailsCarGap = AppSpacing.xxl;
  static const double rentalDetailsRadioGap = AppSpacing.md;
  static const double rentalDetailsGroupGap = AppSpacing.xl;
  static const double rentalDetailsDividerGap = AppSpacing.xxl;
  static const double inlineSelectColumnGap = AppSpacing.xl;
  static const double inlineSelectValueGap = AppSpacing.xs;

  // Página Dashboard Admin web.
  static const double dashboardMargin = AppSpacing.xxl;
  static const double dashboardColumnGap = AppSpacing.xxl;
  static const double dashboardCardGap = AppSpacing.xxl;
  static const double dashboardTitleGap = AppSpacing.xl;
}

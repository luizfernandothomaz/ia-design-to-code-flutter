import 'dart:convert';
import 'dart:io';

import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

/// Garante que lib/design_system/tokens/app_tokens.dart espelha
/// design/estilos/tokens.json (a fonte da verdade).
void main() {
  final json =
      jsonDecode(File('design/estilos/tokens.json').readAsStringSync())
          as Map<String, dynamic>;
  final paleta = json['paleta'] as Map<String, dynamic>;

  Color hex(String value) =>
      Color(int.parse('FF${value.replaceFirst('#', '')}', radix: 16));

  Color resolve(String ref) {
    final [grupo, tom] = ref.split('.');
    return hex((paleta[grupo] as Map<String, dynamic>)[tom] as String);
  }

  group('paleta', () {
    const dart = <String, Map<String, Color>>{
      'primary': {
        '0': AppPalette.white,
        '100': AppPalette.primary100, '200': AppPalette.primary200,
        '300': AppPalette.primary300, '400': AppPalette.primary400,
        '500': AppPalette.primary500, '600': AppPalette.primary600,
        '700': AppPalette.primary700, '800': AppPalette.primary800,
        '900': AppPalette.primary900,
      },
      'secondary': {
        '100': AppPalette.secondary100, '200': AppPalette.secondary200,
        '300': AppPalette.secondary300, '400': AppPalette.secondary400,
        '500': AppPalette.secondary500, '600': AppPalette.secondary600,
        '700': AppPalette.secondary700, '800': AppPalette.secondary800,
        '900': AppPalette.secondary900,
      },
      'success': {
        '100': AppPalette.success100, '200': AppPalette.success200,
        '300': AppPalette.success300, '400': AppPalette.success400,
        '500': AppPalette.success500, '600': AppPalette.success600,
        '700': AppPalette.success700, '800': AppPalette.success800,
        '900': AppPalette.success900,
      },
      'error': {
        '100': AppPalette.error100, '200': AppPalette.error200,
        '300': AppPalette.error300, '400': AppPalette.error400,
        '500': AppPalette.error500, '600': AppPalette.error600,
        '700': AppPalette.error700, '800': AppPalette.error800,
        '900': AppPalette.error900,
      },
      'warning': {
        '100': AppPalette.warning100, '200': AppPalette.warning200,
        '300': AppPalette.warning300, '400': AppPalette.warning400,
        '500': AppPalette.warning500, '600': AppPalette.warning600,
        '700': AppPalette.warning700, '800': AppPalette.warning800,
        '900': AppPalette.warning900,
      },
      'info': {
        '100': AppPalette.info100, '200': AppPalette.info200,
        '300': AppPalette.info300, '400': AppPalette.info400,
        '500': AppPalette.info500, '600': AppPalette.info600,
        '700': AppPalette.info700, '800': AppPalette.info800,
        '900': AppPalette.info900,
      },
      'extra': {'surfaceMuted': AppPalette.surfaceMuted},
    };

    for (final MapEntry(key: grupo, value: tons) in paleta.entries) {
      test(grupo, () {
        final esperado = {
          for (final MapEntry(:key, :value)
              in (tons as Map<String, dynamic>).entries)
            if (!key.startsWith('_')) key: hex(value as String),
        };
        expect(dart[grupo], esperado);
      });
    }
  });

  test('cores semânticas', () {
    const dart = <String, Color>{
      'primary': AppColors.primary,
      'primaryPressed': AppColors.primaryPressed,
      'primaryDisabled': AppColors.primaryDisabled,
      'primarySoft': AppColors.primarySoft,
      'onPrimary': AppColors.onPrimary,
      'background': AppColors.background,
      'surface': AppColors.surface,
      'surfaceMuted': AppColors.surfaceMuted,
      'surfacePressed': AppColors.surfacePressed,
      'textPrimary': AppColors.textPrimary,
      'textSecondary': AppColors.textSecondary,
      'textMuted': AppColors.textMuted,
      'placeholder': AppColors.placeholder,
      'textDisabled': AppColors.textDisabled,
      'border': AppColors.border,
      'borderHover': AppColors.borderHover,
      'borderSubtle': AppColors.borderSubtle,
      'divider': AppColors.divider,
      'focusRing': AppColors.focusRing,
      'success': AppColors.success,
      'error': AppColors.error,
      'warning': AppColors.warning,
      'info': AppColors.info,
      'infoPressed': AppColors.infoPressed,
      'infoDisabled': AppColors.infoDisabled,
      'infoSoft': AppColors.infoSoft,
      'favorite': AppColors.favorite,
      'rating': AppColors.rating,
    };
    final cores = json['cores'] as Map<String, dynamic>;
    expect(dart, {
      for (final MapEntry(:key, :value) in cores.entries)
        key: resolve(value as String),
    });
  });

  test('tipografia', () {
    final tipo = json['tipografia'] as Map<String, dynamic>;
    final estilos = tipo['estilos'] as Map<String, dynamic>;
    const dart = <String, AppTextStyleSet>{
      'display': AppTextStyles.display,
      'h1': AppTextStyles.h1,
      'h2': AppTextStyles.h2,
      'h3': AppTextStyles.h3,
      'h4': AppTextStyles.h4,
      'h5': AppTextStyles.h5,
      'title': AppTextStyles.title,
      'body': AppTextStyles.body,
      'bodySmall': AppTextStyles.bodySmall,
      'caption': AppTextStyles.caption,
      'overline': AppTextStyles.overline,
    };
    expect(dart.keys.toSet(), estilos.keys.toSet());
    for (final MapEntry(:key, :value) in estilos.entries) {
      final e = value as Map<String, dynamic>;
      expect(dart[key]!.fontSize, (e['tamanho'] as num).toDouble(), reason: key);
      expect(dart[key]!.height, (e['alturaLinha'] as num?)?.toDouble(),
          reason: key);
      expect(
        dart[key]!.letterSpacing,
        (e['espacamentoLetras'] as num?)?.toDouble(),
        reason: key,
      );
    }

    final pesos = tipo['pesos'] as Map<String, dynamic>;
    const set = AppTextStyles.body;
    expect(set.regular.fontWeight!.value, pesos['regular']);
    expect(set.medium.fontWeight!.value, pesos['medium']);
    expect(set.semibold.fontWeight!.value, pesos['semibold']);
    expect(set.bold.fontWeight!.value, pesos['bold']);
    expect(set.regular.fontFamily, AppTextStyleSet.fontFamily);
  });

  test('espaçamento', () {
    const dart = <String, double>{
      'xxs': AppSpacing.xxs,
      'xs': AppSpacing.xs,
      'sm': AppSpacing.sm,
      'md': AppSpacing.md,
      'lg': AppSpacing.lg,
      'xl': AppSpacing.xl,
      'xxl': AppSpacing.xxl,
      'xxxl': AppSpacing.xxxl,
      'huge': AppSpacing.huge,
    };
    final esp = json['espacamento'] as Map<String, dynamic>;
    expect(dart, {
      for (final MapEntry(:key, :value) in esp.entries)
        if (!key.startsWith('_')) key: (value as num).toDouble(),
    });
  });

  test('raio', () {
    final raio = json['raio'] as Map<String, dynamic>;
    expect(AppRadius.button, raio['button']);
    expect(AppRadius.card, raio['card']);
    expect(AppRadius.input, raio['input']);
    expect(AppRadius.full, raio['full']);
  });

  test('medidas de componentes', () {
    final comp = json['componentes'] as Map<String, dynamic>;
    final botao = comp['botao'] as Map<String, dynamic>;
    final esp = json['espacamento'] as Map<String, dynamic>;
    expect(AppSizes.buttonHeightSmall, botao['alturaSmall']);
    expect(AppSizes.buttonHeightMedium, botao['alturaMedium']);
    expect(AppSizes.buttonHeightLarge, botao['alturaLarge']);
    expect(AppSizes.buttonHeightCard, botao['alturaCard']);
    expect(AppSizes.buttonPaddingHorizontalSmall,
        esp[botao['paddingHorizontalSmall']]);
    expect(AppSizes.buttonPaddingHorizontalMedium,
        esp[botao['paddingHorizontalMedium']]);
    expect(AppSizes.buttonPaddingHorizontalLarge,
        esp[botao['paddingHorizontalLarge']]);
    expect(AppSizes.buttonPaddingHorizontalCard,
        esp[botao['paddingHorizontalCard']]);
    expect(AppSizes.buttonIconGap, esp[botao['gapIcone']]);
    expect(AppSizes.focusBorderWidth, botao['bordaFoco']);
    final campo = comp['campoTexto'] as Map<String, dynamic>;
    expect(AppSizes.inputHeight, campo['altura']);
    expect(AppSizes.inputPaddingHorizontal, esp[campo['paddingHorizontalRegular']]);
    expect(AppSizes.inputPaddingHorizontalCompact, esp[campo['paddingHorizontalCompact']]);
    expect(AppSizes.selectPaddingRight, esp[campo['paddingDireitaSelect']]);
    expect(AppSizes.inputLabelGap, esp[campo['gapLabel']]);
    final icones = comp['icone'] as Map<String, dynamic>;
    final radio = comp['radio'] as Map<String, dynamic>;
    expect(AppSizes.radioSize, icones[radio['tamanho']]);
    expect(AppSizes.radioDotSize, esp[radio['ponto']]);
    expect(AppSizes.radioLabelGap, esp[radio['gapLabel']]);
    expect(AppSizes.controlBorderWidth, radio['borda']);
    final check = comp['checkbox'] as Map<String, dynamic>;
    expect(AppSizes.checkboxSize, icones[check['tamanhoRegular']]);
    expect(AppSizes.checkboxSizeCompact, icones[check['tamanhoCompact']]);
    expect(AppSizes.controlBorderWidth, check['borda']);
    expect(AppSizes.checkboxTilePaddingHorizontal, esp[check['paddingHorizontalRegular']]);
    expect(AppSizes.checkboxTilePaddingHorizontalCompact,
        esp[check['paddingHorizontalCompact']]);
    expect(AppSizes.checkboxTilePaddingVertical, esp[check['paddingVertical']]);
    expect(AppSizes.checkboxTileGap, esp[check['gapRegular']]);
    expect(AppSizes.checkboxTileGapCompact, esp[check['gapCompact']]);
    final icone = comp['icone'] as Map<String, dynamic>;
    expect(AppSizes.iconSm, icone['tamanhoSm']);
    expect(AppSizes.iconMd, icone['tamanhoMd']);
    expect(AppSizes.iconLg, icone['tamanhoLg']);
    final card = comp['card'] as Map<String, dynamic>;
    expect(AppSizes.cardPadding, esp[card['padding']]);
    expect(AppSizes.cardPaddingCompact, esp[card['paddingCompact']]);
    final carro = comp['cardCarro'] as Map<String, dynamic>;
    expect(AppSizes.carCardHeight, carro['alturaVertical']);
    expect(AppSizes.carCardMinWidth, carro['larguraMinima']);
    expect(AppSizes.carCardHeightCompact, carro['alturaVerticalCompact']);
    expect(AppSizes.carCardHeightHorizontal, carro['alturaHorizontal']);
    expect(AppSizes.carCardFooterGap, esp[carro['gapRodape']]);
    expect(AppSizes.carCardHeaderGapHorizontal, esp[carro['gapCabecalhoHorizontal']]);
    expect(AppSizes.favoriteSize, icone[carro['favoritoRegular']]);
    expect(AppSizes.favoriteSizeCompact, icone[carro['favoritoCompact']]);
    final spec = comp['specCarro'] as Map<String, dynamic>;
    expect(AppSizes.carSpecIconSize, icone[spec['iconeRegular']]);
    expect(AppSizes.carSpecIconSizeCompact, icone[spec['iconeCompact']]);
    expect(AppSizes.carSpecGap, esp[spec['gap']]);
    expect(AppSizes.carSpecStackGap, esp[spec['gapEmpilhado']]);
    final avaliacao = comp['avaliacao'] as Map<String, dynamic>;
    expect(AppSizes.ratingStarSize, icone[avaliacao['iconeRegular']]);
    expect(AppSizes.ratingStarSizeCompact, icone[avaliacao['iconeCompact']]);
    expect(AppSizes.ratingStarGap, esp[avaliacao['gap']]);
    final preco = comp['preco'] as Map<String, dynamic>;
    expect(AppSizes.pricePeriodGap, esp[preco['gapPeriodo']]);
    final pagamento = comp['metodoPagamento'] as Map<String, dynamic>;
    expect(AppSizes.paymentTileHeight, pagamento['alturaRegular']);
    expect(AppSizes.paymentTilePadding, esp[pagamento['paddingRegular']]);
    expect(AppSizes.paymentTilePaddingCompact, esp[pagamento['paddingCompact']]);
    expect(AppSizes.paymentTileRadioGap, esp[pagamento['gapRadio']]);
    expect(AppSizes.paymentTileContentGap, esp[pagamento['gapConteudoRegular']]);
    expect(AppSizes.paymentTileContentGapCompact, esp[pagamento['gapConteudoCompact']]);
    final divisor = comp['divisor'] as Map<String, dynamic>;
    expect(AppSizes.dividerThickness, divisor['espessura']);
    final barra = comp['barraTopo'] as Map<String, dynamic>;
    expect(AppSizes.topBarControlSize, barra['tamanhoControle']);
    expect(AppSizes.topBarPaddingVertical, esp[barra['paddingVertical']]);
    expect(AppSizes.topBarPaddingHorizontal, esp[barra['paddingHorizontal']]);
    expect(AppSizes.topBarLogoGap, esp[barra['gapLogoBusca']]);
    expect(AppSizes.topBarActionGap, esp[barra['gapAcoes']]);
    final busca = comp['busca'] as Map<String, dynamic>;
    expect(AppSizes.searchHeight, busca['altura']);
    expect(AppSizes.searchPaddingHorizontal, esp[busca['paddingHorizontal']]);
    expect(AppSizes.searchIconGap, esp[busca['gapIcone']]);
    final botaoIcone = comp['botaoIcone'] as Map<String, dynamic>;
    expect(AppSizes.iconButtonSize, botaoIcone['tamanho']);
    expect(AppSizes.badgeSize, esp[botaoIcone['badge']]);
    expect(AppSizes.avatarSize, (comp['avatar'] as Map<String, dynamic>)['tamanho']);
    final banner = comp['banner'] as Map<String, dynamic>;
    expect(AppSizes.bannerPadding, esp[banner['padding']]);
    expect(AppSizes.bannerTitleGap, esp[banner['gapTitulo']]);
    expect(AppSizes.bannerButtonGap, esp[banner['gapBotao']]);
    final seletor = comp['seletorRetirada'] as Map<String, dynamic>;
    expect(AppSizes.pickerPaddingVertical, esp[seletor['paddingVertical']]);
    expect(AppSizes.pickerPaddingHorizontal, esp[seletor['paddingHorizontal']]);
    expect(AppSizes.pickerRadioGap, esp[seletor['gapRadio']]);
    expect(AppSizes.pickerColumnGap, esp[seletor['gapColuna']]);
    expect(AppSizes.pickerLabelGap, esp[seletor['gapLabel']]);
    expect(AppSizes.pickerSwapGap, esp[seletor['gapTroca']]);
    expect(
      AppSizes.pickerPaddingHorizontalNarrow,
      esp[seletor['paddingHorizontalEstreito']],
    );
    expect(AppSizes.pickerOverlapGap, esp[seletor['gapPaineisSobreposto']]);
    final rodape = comp['rodape'] as Map<String, dynamic>;
    expect(AppSizes.footerPadding, esp[rodape['padding']]);
    expect(AppSizes.footerLogoGap, esp[rodape['gapLogoTexto']]);
    expect(AppSizes.footerTitleGap, esp[rodape['gapTituloLinks']]);
    expect(AppSizes.footerLinkGap, esp[rodape['gapLinks']]);
    expect(AppSizes.footerColumnGap, esp[rodape['gapColunas']]);
    expect(AppSizes.footerDividerGap, esp[rodape['gapDivisor']]);
    expect(AppSizes.footerBottomGap, esp[rodape['gapBase']]);
    expect(AppSizes.footerLegalGap, esp[rodape['gapLinksLegais']]);
    final pagina = comp['paginaWeb'] as Map<String, dynamic>;
    expect(AppSizes.pageMargin, esp[pagina['margem']]);
    expect(AppSizes.pageSectionGap, esp[pagina['gapSecoes']]);
    expect(AppSizes.pageTitleGapBefore, esp[pagina['gapAntesTitulo']]);
    expect(AppSizes.pageTitleGapAfter, esp[pagina['gapDepoisTitulo']]);
    expect(AppSizes.pageGridGap, esp[pagina['gapGrade']]);
    expect(AppSizes.pageTitleInset, esp[pagina['recuoTitulo']]);
    expect(AppSizes.pageFooterGap, esp[pagina['gapRodape']]);
    final filtro = comp['filtro'] as Map<String, dynamic>;
    expect(AppSizes.filterSidebarWidth, filtro['largura']);
    expect(AppSizes.filterPadding, esp[filtro['padding']]);
    expect(AppSizes.dividerThickness, filtro['borda']);
    expect(AppSizes.filterGroupGap, esp[filtro['gapGrupos']]);
    expect(AppSizes.filterTitleGap, esp[filtro['gapTituloOpcoes']]);
    expect(AppSizes.filterOptionGap, esp[filtro['gapOpcoes']]);
    expect(AppSizes.filterCheckboxGap, esp[filtro['gapCaixaTexto']]);
    expect(AppSizes.filterValueGap, esp[filtro['gapValor']]);
    final slider = comp['slider'] as Map<String, dynamic>;
    expect(AppSizes.sliderTrackHeight, esp[slider['trilho']]);
    expect(slider['polegar'], 'tamanhoSm');
    expect(AppSizes.sliderThumbSize, AppSizes.iconSm);
    expect(AppSizes.sliderThumbRing, esp[slider['anel']]);
    final categoria = comp['paginaCategoria'] as Map<String, dynamic>;
    expect(AppSizes.categoryPadding, esp[categoria['padding']]);
    expect(AppSizes.categoryColumns, categoria['colunas']);
    expect(AppSizes.categorySectionGap, esp[categoria['gapSecoes']]);
    expect(AppSizes.categoryGridGap, esp[categoria['gapGrade']]);
    expect(AppSizes.categoryFooterGap, esp[categoria['gapRodape']]);
    expect(
      AppSizes.avatarSizeLarge,
      (comp['avatar'] as Map<String, dynamic>)['tamanhoGrande'],
    );
    final galeria = comp['galeria'] as Map<String, dynamic>;
    expect(AppSizes.galleryImageHeight, galeria['alturaImagem']);
    expect(AppSizes.galleryThumbnailHeight, galeria['alturaMiniatura']);
    expect(AppSizes.galleryThumbnailGap, esp[galeria['gapMiniaturas']]);
    expect(AppSizes.gallerySelectionBorder, galeria['bordaSelecao']);
    expect(AppSizes.gallerySelectionPadding, esp[galeria['paddingSelecao']]);
    final painel = comp['painelCarro'] as Map<String, dynamic>;
    expect(AppSizes.carDetailPadding, esp[painel['padding']]);
    expect(AppSizes.carDetailNameGap, esp[painel['gapNomeAvaliacao']]);
    expect(AppSizes.carDetailRatingGap, esp[painel['gapEstrelasTexto']]);
    expect(AppSizes.carDetailDescriptionGap, esp[painel['gapDescricao']]);
    expect(AppSizes.carDetailSpecsGap, esp[painel['gapSpecs']]);
    expect(AppSizes.carDetailSpecRowGap, esp[painel['gapLinhasSpecs']]);
    expect(AppSizes.carDetailSpecColumnGap, esp[painel['gapColunasSpecs']]);
    final reviews = comp['reviews'] as Map<String, dynamic>;
    expect(AppSizes.reviewsPadding, esp[reviews['padding']]);
    expect(AppSizes.reviewsTitleBadgeGap, esp[reviews['gapTituloBadge']]);
    expect(AppSizes.reviewsHeaderGap, esp[reviews['gapCabecalho']]);
    expect(AppSizes.reviewsItemGap, esp[reviews['gapReviews']]);
    expect(AppSizes.reviewAvatarGap, esp[reviews['gapAvatar']]);
    expect(AppSizes.reviewTextGap, esp[reviews['gapTexto']]);
    expect(AppSizes.reviewsShowAllGap, esp[reviews['gapVerTodos']]);
    final badge = comp['badgeContagem'] as Map<String, dynamic>;
    expect(AppSizes.countBadgeHeight, badge['altura']);
    expect(AppSizes.countBadgeHeight, AppSizes.buttonHeightSmall);
    expect(
      AppSizes.countBadgePaddingHorizontal,
      esp[badge['paddingHorizontal']],
    );
    final detalhe = comp['paginaDetalhe'] as Map<String, dynamic>;
    expect(AppSizes.detailSectionGap, esp[detalhe['gapSecoes']]);
    expect(AppSizes.detailTitleGapBefore, esp[detalhe['gapAntesTitulo']]);
    expect(AppSizes.detailTitleGapAfter, esp[detalhe['gapDepoisTitulo']]);
    expect(AppSizes.detailTitleInset, esp[detalhe['recuoTitulo']]);
    expect(AppSizes.detailColumns, detalhe['colunas']);
    final secao = comp['secaoFormulario'] as Map<String, dynamic>;
    expect(AppSizes.formSectionHeaderGap, esp[secao['gapCabecalho']]);
    expect(AppSizes.formRowGap, esp[secao['gapLinhas']]);
    expect(AppSizes.formColumnGap, esp[secao['gapColunas']]);
    expect(AppSizes.formGroupGap, esp[secao['gapGrupos']]);
    final resumo = comp['resumoAluguel'] as Map<String, dynamic>;
    expect(resumo['alturaFoto'], 'galeria.alturaMiniatura');
    expect(AppSizes.rentalSummaryPhotoHeight, AppSizes.galleryThumbnailHeight);
    expect(AppSizes.rentalSummaryHeaderGap, esp[resumo['gapCabecalho']]);
    expect(AppSizes.rentalSummaryPhotoGap, esp[resumo['gapFotoNome']]);
    expect(AppSizes.rentalSummaryNameGap, esp[resumo['gapNomeAvaliacao']]);
    expect(AppSizes.rentalSummaryDividerGap, esp[resumo['gapDivisor']]);
    expect(AppSizes.rentalSummaryRowGap, esp[resumo['gapLinhas']]);
    expect(AppSizes.rentalSummaryPromoGap, esp[resumo['gapCupom']]);
    expect(AppSizes.rentalSummaryTotalGap, esp[resumo['gapTotal']]);
    final nota = comp['nota'] as Map<String, dynamic>;
    expect(nota['icone'], 'tamanhoLg');
    expect(AppSizes.noteIconSize, AppSizes.iconLg);
    expect(AppSizes.noteIconGap, esp[nota['gapIconeTitulo']]);
    expect(AppSizes.noteTitleGap, esp[nota['gapTituloTexto']]);
    final paginaPag = comp['paginaPagamento'] as Map<String, dynamic>;
    expect(AppSizes.paymentMargin, esp[paginaPag['margem']]);
    expect(AppSizes.paymentColumnGap, esp[paginaPag['gapColunas']]);
    expect([
      AppSizes.paymentMainFlex,
      AppSizes.paymentSummaryFlex,
    ], paginaPag['proporcaoColunas']);
    expect(AppSizes.paymentSectionGap, esp[paginaPag['gapSecoes']]);
    expect(AppSizes.paymentMethodGap, esp[paginaPag['gapMetodos']]);
    expect(AppSizes.paymentButtonGap, esp[paginaPag['gapBotao']]);
    final menu = comp['menuLateral'] as Map<String, dynamic>;
    expect(AppSizes.sideNavWidth, menu['largura']);
    expect(AppSizes.sideNavPaddingHorizontal, esp[menu['paddingHorizontal']]);
    expect(AppSizes.sideNavPaddingTop, esp[menu['paddingTopo']]);
    expect(AppSizes.sideNavPaddingBottom, esp[menu['paddingBase']]);
    expect(AppSizes.sideNavItemHeight, menu['alturaItem']);
    expect(AppSizes.sideNavItemPadding, esp[menu['paddingItem']]);
    expect(AppSizes.sideNavIconGap, esp[menu['gapIconeRotulo']]);
    expect(AppSizes.sideNavItemGap, esp[menu['gapItens']]);
    expect(AppSizes.sideNavTitleGap, esp[menu['gapTituloItens']]);
    expect(AppSizes.sideNavSectionGap, esp[menu['gapSecoes']]);
    final toggle = comp['alternadorTema'] as Map<String, dynamic>;
    expect(AppSizes.themeToggleKnobSize, toggle['tamanhoBotao']);
    expect(AppSizes.themeTogglePadding, esp[toggle['padding']]);
    final donut = comp['graficoDonut'] as Map<String, dynamic>;
    expect(AppSizes.donutSize, donut['tamanho']);
    expect(AppSizes.donutThickness, donut['espessura']);
    expect(AppSizes.donutSegmentGap, esp[donut['gapSegmentos']]);
    expect(AppColors.chartSeries, [
      for (final ref in donut['cores'] as List) resolve(ref as String),
    ]);
    expect(AppSizes.chartLegendDotSize, donut['tamanhoPontoLegenda']);
    expect(AppSizes.chartLegendDotGap, esp[donut['gapPontoLegenda']]);
    expect(AppSizes.donutLegendGap, esp[donut['gapGraficoLegenda']]);
    final transacao = comp['transacao'] as Map<String, dynamic>;
    expect(AppSizes.transactionPhotoWidth, transacao['larguraFoto']);
    expect(AppSizes.transactionPhotoGap, esp[transacao['gapFotoTexto']]);
    expect(
      AppSizes.transactionPaddingVertical,
      esp[transacao['paddingVertical']],
    );
    expect(AppSizes.transactionTextGap, esp[transacao['gapLinhasTexto']]);
    final detalhes = comp['detalhesAluguel'] as Map<String, dynamic>;
    expect(AppSizes.rentalDetailsMapHeight, detalhes['alturaMapa']);
    expect(AppSizes.rentalDetailsPhotoHeight, detalhes['alturaFoto']);
    expect(AppSizes.rentalDetailsTitleGap, esp[detalhes['gapTituloMapa']]);
    expect(AppSizes.rentalDetailsMapGap, esp[detalhes['gapMapaCarro']]);
    expect(AppSizes.rentalDetailsPhotoGap, esp[detalhes['gapFotoNome']]);
    expect(AppSizes.rentalDetailsNameGap, esp[detalhes['gapNomeTipo']]);
    expect(AppSizes.rentalDetailsCarGap, esp[detalhes['gapCarroGrupos']]);
    expect(AppSizes.rentalDetailsRadioGap, esp[detalhes['gapRadioCampos']]);
    expect(AppSizes.rentalDetailsGroupGap, esp[detalhes['gapGrupos']]);
    expect(AppSizes.rentalDetailsDividerGap, esp[detalhes['gapDivisor']]);
    expect(AppSizes.inlineSelectColumnGap, esp[detalhes['gapColunas']]);
    expect(AppSizes.inlineSelectValueGap, esp[detalhes['gapCampoValor']]);
    final paginaDash = comp['paginaDashboard'] as Map<String, dynamic>;
    expect(AppSizes.dashboardMargin, esp[paginaDash['margem']]);
    expect(AppSizes.dashboardColumnGap, esp[paginaDash['gapColunas']]);
    expect(AppSizes.dashboardCardGap, esp[paginaDash['gapCards']]);
    expect(AppSizes.dashboardTitleGap, esp[paginaDash['gapTituloConteudo']]);
  });

  test('tema usa os tokens', () {
    final theme = AppTheme.light;
    expect(theme.colorScheme.primary, AppColors.primary);
    expect(theme.scaffoldBackgroundColor, AppColors.background);
    expect(theme.textTheme.bodyLarge!.fontFamily, AppTextStyleSet.fontFamily);
    expect(theme.textTheme.bodyLarge!.color, AppColors.textPrimary);
    expect(theme.inputDecorationTheme.fillColor, AppColors.surfaceMuted);
  });

  test('breakpoints', () {
    final bp = json['breakpoints'] as Map<String, dynamic>;
    expect(AppBreakpoints.mobile, bp['mobile']);
    expect(AppBreakpoints.minimum, bp['minimo']);
    expect(AppBreakpoints.wide, bp['largo']);
  });
}

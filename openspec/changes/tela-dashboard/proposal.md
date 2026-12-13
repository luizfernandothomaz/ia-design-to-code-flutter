# Change: tela-dashboard

## Por quê
Implementar a Dashboard Admin web (`design/telas/car-rent-web/HF - Dashboard Admin Car Rent (1).png`, 1440 × 1024):
menu lateral, detalhes do aluguel com mapa, gráfico dos 5 carros mais alugados e transações recentes.

## O que muda
- Componentes novos (teste + golden):
  - `AppSideNav`, `AppSideNavSection`, `AppSideNavItem` (`side_nav/`): menu lateral com seções em overline, item
    selecionado em primary, `trailing` e `footer` na base. Rola quando a altura não basta.
  - `AppThemeToggle` (`theme_toggle/`): sol/lua.
  - `DonutChart` + `ChartLegendItem` (`donut_chart/`): donut desenhado com `CustomPainter`, total no centro.
  - `InlineSelect` + `InlineSelectRow` (`inline_select/`): seleção sem caixa (rótulo, valor, seta) em colunas com
    divisória vertical.
  - `TransactionItem` (`transaction_item/`).
  - `CardTitleBar` (`card_title_bar/`): título h5 bold + ação à direita.
  - `RentalDetailsCard` (`rental_details_card/`): título, mapa, carro, grupos e total; `expand` empurra o total para a
    base.
- `AppLink.small` (caption) para o "View All" + teste.
- Tokens: `AppColors.chartSeries` e `componentes.menuLateral`, `alternadorTema`, `graficoDonut`, `transacao`,
  `detalhesAluguel`, `paginaDashboard`, com paridade em `app_tokens_test.dart`.
- Tela `lib/features/dashboard/dashboard/` com mock, widget test (6), golden (1440 × 1024), rota `/dashboard` e
  manifesto. Os cards ocupam pelo menos a altura visível; com tela mais baixa, o conteúdo e o menu rolam.

## Medições (PNG 2x, em pt)
| Item | Imagem | Token |
|---|---|---|
| Menu lateral | 286 de largura, item 254 × 56 a cada 60 | `sideNavWidth`, `sideNavItemHeight`, `xxs` |
| Rótulo do menu | 18 medium, secondary 300 | `title` medium, `textSecondary` |
| Margem / colunas / cards | 32 | `xxl` |
| Mapa | 486 × 272 | `rentalDetailsMapHeight` |
| Foto do carro | 132 × 72 | `rentalDetailsPhotoHeight` |
| Donut | 220, anel ~22 | `donutSize`, `donutThickness` |
| Ponto da legenda | 12 | `chartLegendDotSize` |
| Foto da transação | ~120 | `transactionPhotoWidth` |

## Decisões (2026-12-13)
1. Cores do donut: paleta info (800, 700, 500, 300, 200), sem cor nova.
2. Medidas fixas (menu, mapa, foto, donut, alternador) como tokens de componente, como na Detail.

## Divergências
Ver `design/manifestos/dashboard.yaml` (`divergencias_conhecidas`).

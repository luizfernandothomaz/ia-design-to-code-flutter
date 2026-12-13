# Change: tela-category

## Por quê
Segunda tela da Fase 1: a Category web (`design/telas/car-rent-web/HF - Category Car Rent.png`, frame 1440 × 2204).
As quatro exportações "HF - Category Car Rent*.png" são o mesmo arquivo: uma tela, sem estados extras.

## O que muda
Componentes novos em `lib/design_system/components/`, cada um com widget test e golden:
- `FilterSidebar`, `FilterGroup`, `FilterOption` e `FilterSidebarLayout`: barra lateral de filtros (360, fundo surface, borda
  direita), grupos com título em overline e opções com checkbox, rótulo e contagem.
- `AppSlider`: trilho 12 (ativo primary, resto border) e polegar primary 16 com anel branco 4. Semântica de slider com
  aumentar/diminuir em passos de 10%.
- `RentalPickerBar`: Pick-Up e Drop-Off com o botão de troca, nos layouts `spaced` (Home) e `overlap` (Category, botão
  sobre o espaço entre os painéis). A Home passou a usá-lo; o golden dela não mudou.

Alterações em componentes existentes:
- `RentalPickerPanel`: `size` `regular` (padding 48) ou `narrow` (padding 24).
- `AppTextStyleSet.letterSpacing` e o estilo `AppTextStyles.overline` (12, espaçamento 2).

Tela: `lib/features/category/category/` (`category_screen.dart`, `category_mock.dart`) com imagens mock em
`assets/mock/category/`. Manifesto: `design/manifestos/category.yaml`.

App: `main.dart` ganhou rotas (`/` Home, `/category` Category) para ver a tela no navegador (`/#/category`).

Tokens novos: `tipografia.estilos.overline`; `componentes.filtro`, `componentes.slider`, `componentes.paginaCategoria`;
`seletorRetirada.paddingHorizontalEstreito` e `gapPaineisSobreposto`. Medida fora da escala: largura 360 da barra
(token de componente, decisão abaixo).

## Medições (PNG 2x, em pt)
| Bloco | Imagem | Implementado |
|---|---|---|
| Barra de filtros | 360, padding 32, borda 1 #F5F7F9 | 360, `xxl`, `divider` |
| Títulos TYPE / CAPACITY / PRICE | 12 semibold #A1B3CB, ~1,6–2 entre letras | `overline` semibold `textSecondary` |
| Opções | caixa 20, gap 12, 20 semibold secondary 400, contagem secondary 300, linhas a 56 | `checkboxSize`, `sm`, h5 semibold `textMuted` / `textSecondary`, linhas a 52 (`xl`) |
| Grupos | título → opções ~24, grupos ~56 | `xl`, `huge` |
| Slider | trilho 12 (296), polegar 16 + anel 4, primary / #A1B3CB; valor 12 abaixo | `sm`, `iconSm` + `xxs`, `primary` / `border`, `sm` |
| Seletor | painéis 485 × 132, padding 24, a 43; botão 60 sobreposto | padding `xl`, a `xxxl` 40, botão 52 sobreposto |
| Conteúdo | padding 32, seletor → cards 36, 3 cards 317 × 388 a 32, "Show more" a 64 | `xxl`, `xxl`, 3 × 317 × 388 a `xxl`, `huge` |

## Decisões (2026-12-13)
1. Títulos dos filtros: novo estilo `overline` (12, espaçamento entre letras 2).
2. Linhas dos filtros a `xl` 24 (52 entre linhas; imagem 56).
3. Seletor igual à imagem: padding `xl` e botão de troca sobreposto a um espaço `xxxl`.
4. Largura da barra de filtros: token de componente 360.

## Divergências
Listadas em `design/manifestos/category.yaml` (`divergencias_conhecidas`).

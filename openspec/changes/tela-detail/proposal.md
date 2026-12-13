# Change: tela-detail

## Por quê
Terceira tela da Fase 1: a Detail web (`design/telas/car-rent-web/HF - Detail Car Rent.png`, frame 1440 × 2620).
Reaproveita a barra do topo, os filtros, os cards e o rodapé; faltavam a galeria, o painel do carro e as reviews.

## O que muda
Componentes novos em `lib/design_system/components/`, cada um com widget test e golden:
- `CarGallery` (+ `CarGalleryItem`): imagem principal de 360 e 3 miniaturas de 124; a escolhida ganha borda primary 2
  com respiro 8.
- `CarDetailPanel` (+ `CarDetailSpec`): nome, favorito, estrelas, descrição, specs em 2 colunas, preço e botão no fim.
- `ReviewList` + `ReviewItem`: título com selo de contagem, avaliações (avatar 56, nome, cargo, data, estrelas, texto)
  e "Show All".
- `AppCountBadge`: selo com número (altura 28, primary).

Alterações em componentes existentes (testes novos; goldens existentes inalterados):
- `PromoBanner`: botão opcional e `expand` (ocupa a altura do pai, foto embaixo) — usado como imagem da galeria.
- `PriceTag.large`: preço h4 e período / preço antigo em body.
- `AppAvatar.size` (`avatarSizeLarge` 56).

Tela: `lib/features/detail/detail/` com imagens mock em `assets/mock/detail/`. Rota `/detail` no `main.dart`.
Manifesto: `design/manifestos/detail.yaml`.

Tokens novos: `avatar.tamanhoGrande`; `componentes.galeria`, `painelCarro`, `reviews`, `badgeContagem`,
`paginaDetalhe`. Medidas fora da escala, como tokens de componente: imagem 360, miniatura 124, borda de seleção 2,
avatar 56 e selo 28 (= botão small).

## Medições (PNG 2x, em pt)
| Bloco | Imagem | Implementado |
|---|---|---|
| Galeria | 492 × 360 + 24 + 3 × 148 × 124 (gap 24); seleção borda 2 + 8 | igual (`xl`, `xs`) |
| Painel | 492 × 508, padding 24; nome 32 bold; estrelas + 14 medium; descrição 20 regular (linha 40) | `xl`; h3 bold; `StarRating` + `bodySmall`; h5 regular (linha 28) |
| Specs | 20 medium secondary 300 / 20 semibold secondary 400, linhas a 44, colunas a 44 | h5 medium `textSecondary` / h5 semibold `textMuted`, `md`, `xxxl` 40 |
| Preço / botão | 28 bold + "days" 16 bold; botão 140 × 56 | h4 bold + body bold; `AppButtonSize.large` |
| Reviews | padding 24; título 20 semibold + selo 44 × 28; avatar 56; nome 20 bold; cargo/data 14 medium; texto 14 (linha 28) | `xl`; h5 semibold + `AppCountBadge`; 56; h5 bold; `bodySmall` medium; `bodySmall` (linha 19,6) |
| Títulos de seção | ~43 antes, ~27 depois, recuo 24 | `xxxl`, `xl`, `xl` |

## Decisões (2026-12-13)
1. Descrição e texto das reviews com os estilos existentes (h5 e bodySmall, altura 1,4).
2. Preço do painel em h4 24 bold.
3. Medidas fixas como tokens de componente: 360, 124, borda 2, avatar 56.
4. Botão Rent Now do painel em `AppButtonSize.large`.

## Divergências
Listadas em `design/manifestos/detail.yaml` (`divergencias_conhecidas`).

# Change: componentes-card-carro

## Por quê
Home, Category e Detail (web) e Catalog (mobile) mostram os carros em cards; o Detail também tem avaliação em
estrelas. Sem esses componentes, as telas não podem ser construídas só com o design system.

## O que muda
Componentes em `lib/design_system/components/`:
- `AppDensity` (`app_density.dart`): `regular` = web; `compact` = mobile. Compartilhado pelos componentes abaixo.
- `AppCard` (`app_card/`): superfície branca, raio `card`, padding `xl` (regular) ou `md` (compact).
- `CarSpecItem` (`car_spec_item/`): ícone + texto (combustível, câmbio, pessoas).
- `FavoriteButton` (`favorite_button/`): coração cheio `favorite` / contorno `textSecondary`; semântica de botão
  alternável.
- `StarRating` (`star_rating/`): estrelas cheias `rating` e vazias em contorno `textSecondary`; só leitura.
- `PriceTag` (`price_tag/`): "$80.00/ day" com preço antigo riscado opcional. Valores chegam formatados.
- `CarCard` + `CarSpec` (`car_card/`): `CarCard(...)` vertical (web e carrossel mobile) e `CarCard.horizontal(...)`
  (lista mobile, sempre compact). Altura fixa medida; largura vem de quem usa; imagem centralizada no espaço livre.
  As specs (ícone + texto) vêm da tela.

Tokens novos (todos do espaçamento e dos ícones existentes, exceto as alturas medidas do card):
- `componentes.card.paddingCompact` (`md`);
- `componentes.cardCarro`: alturas 388 / 286 / 240, estilos, gap do rodapé `xl`, gap do cabeçalho horizontal `sm`,
  favorito `iconLg` / `iconMd`, botão `card` / `medium`;
- `componentes.specCarro`, `componentes.avaliacao`, `componentes.preco`.

Testes: `test/helpers/car_image.dart` + `test/fixtures/car_nissan_gtr.png` (foto mock recortada da Home, só para
testes e goldens).

## Medições (PNG 2x)
| Item | Web (regular) | Mobile (compact) | Token |
|---|---|---|---|
| Card vertical | 304 × 388, padding 24 | 240 × 286, padding 16 | `carCardHeight*`, `xl` / `md` |
| Card horizontal (lista) | – | 327 × 240, padding 16 | `carCardHeightHorizontal` |
| Nome | "Nissan GT - R" 20 bold | "Koenigsegg" 16 bold | `h5` / `body` |
| Tipo | "Sport" 14 bold, secondary 300 | 12 bold | `bodySmall` / `caption` |
| Coração | glifo ~22 | glifo ~20 (carrossel), ~14 (lista) | `iconLg` / `iconMd` |
| Spec: ícone | glifo ~20–22 → caixa 24 | caixa ~14 | `iconLg` / `iconSm` |
| Spec: texto | "Manual" 14 medium | 12 medium | `bodySmall` / `caption` |
| Spec: ícone → texto | ~5–6 | ~4–5 | `xxs` (4) |
| Specs na linha (vertical) | distribuídas na largura (posições iguais em todos os cards) | idem | `spaceBetween` |
| Specs empilhadas (lista) | – | passo ~30 (ícone 16 + ~14) | `sm` (12) |
| Specs → rodapé | 24 | ~26 | `xl` |
| Preço | "$80.00/" 20 bold + "day" 14 bold, gap ~4 | 16 bold + 12 bold | `h5` / `body`, `xxs` |
| Preço antigo | 14 bold riscado | 12 bold riscado | período |
| Botão | 116 × 44 "Rent Now" | 100 × 36 "Rental Now" | `AppButtonSize.card` / `medium` |
| Estrelas | glifo ~17, passo 22 | glifo ~10, passo 16 | `iconMd` / `iconSm`, `xxs` |
| Estrela cheia / vazia | warning / secondary 300 | idem | `rating` / `textSecondary` |

Conferência do golden web contra a Home (pt a partir do topo do card): título 27 (27), tipo 57 (57), specs 274–294
(274–294,5), botão 320–363 (320–363,5); colunas das specs a ±1 pt.

## Decisões (2026-12-12)
1. Estrelas arredondadas para os tokens de ícone: 20 (web) e 16 (mobile), gap `xxs`. A linha fica ~10% mais larga
   que a imagem (mesmo critério usado nos ícones do mobile).
2. Ícone → texto das specs: `xxs` (4).
3. Specs empilhadas na lista mobile: `sm` (12).
4. Volante (spec "Manual") segue faltando na biblioteca: o `CarCard` recebe a lista de specs da tela. Os goldens
   usam `setting-2` no lugar.

## Divergências
- Textos ~3% mais estreitos na imagem (nomes, specs, preço), o mesmo padrão do checkbox: provável letter-spacing
  não documentado. Mantido sem letter-spacing; o texto da última spec encosta ~3 pt mais perto da borda.
- Estrelas: web passo 24 (imagem 22); mobile caixa 16 (imagem ~12).
- Coração da lista mobile: ~14 na imagem; usado `iconMd` (20), igual ao carrossel.
- Specs → rodapé no carrossel mobile: ~26 na imagem; usado `xl` (24).
- Botão mobile: 100 de largura na imagem; com padding `md` fica ~96 (largura vem do texto).
- Com preço antigo, as duas linhas de texto (47,6) passam da altura do botão (44): o rodapé tem a altura do botão e o
  preço fica centralizado, como na imagem.
- Toque do favorito: área = ícone (24 / 20), menor que o alvo mínimo recomendado de 44/48.

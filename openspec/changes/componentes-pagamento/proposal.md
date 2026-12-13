# Change: componentes-pagamento

## Por quê
A tela Payment (web e mobile) tem seções com cabeçalho ("Billing Info", "Step 1 of 4"), métodos de pagamento
selecionáveis e o resumo de valores (Subtotal, Tax, Total) com uma linha divisória. Sem esses componentes, a tela não
pode ser construída só com o design system.

## O que muda
Componentes em `lib/design_system/components/` (todos com `AppDensity`: `regular` = web, `compact` = mobile):
- `SectionHeader` (`section_header/`): título, subtítulo e passo opcionais. Web: passo na linha do subtítulo; mobile: na
  linha do título. O título é cabeçalho na semântica.
- `PaymentMethodTile` (`payment_method_tile/`): radio + nome + logo (`trailing`) em fundo muted. Selecionado, mostra
  `child` abaixo (ex.: dados do cartão com `AppTextField` de fundo `surface`). Os logos das marcas ficam com a tela.
- `PriceRow` (`price_row/`): "Subtotal  $80.00"; `PriceRow.total` com título, legenda e valor grande.
- `AppDivider` (`app_divider/`): linha de 1 pt na cor `divider`.

Tokens novos:
- cor `divider` = secondary.100;
- `componentes.cabecalhoSecao`, `componentes.metodoPagamento`, `componentes.linhaPreco`, `componentes.divisor`.

## Medições (PNG 2x)
| Item | Web (regular) | Mobile (compact) | Token |
|---|---|---|---|
| Título da seção | "Billing Info" 20 bold | "Payment Method" 16 bold | `h5` / `body` |
| Subtítulo e passo | 14 medium, secondary 300 | 12 medium | `bodySmall` / `caption` |
| Passo | linha do subtítulo, à direita | linha do título, à direita | – |
| Tile fechado | 56 de altura (PayPal, Bitcoin) | ~51 (padding 16 + rótulo) | `inputHeight` / `md` |
| Painel aberto | padding 24, radio 16, rótulo a 8 | padding 16, radio 16, rótulo a 8 | `xl` / `md`, `xs` |
| Rótulo do método | "Credit Card" 16 semibold | "PayPal" 14 semibold | `body` / `bodySmall` |
| Cabeçalho → conteúdo do painel | ~30 | ~21 | `xxl` / `lg` |
| Linha de preço | "Subtotal" 16 medium secondary 300; "$80.00" 16 semibold | rótulo 12; valor 16 | `body`/`caption`, `body` |
| Total | título 20 bold; legenda 14 medium; valor 32 bold | 16 bold; 12 medium; 20 bold | `h5`/`h3` e `body`/`h5` |
| Divisória | 1 pt, renderiza #ECF2F8 | idem | `divider`, 1 |

## Decisões (2026-12-12)
1. Método de pagamento no web com o layout do painel aberto também quando fechado (padding 24, rótulo a 8 do
   radio), como o mobile faz.
2. Divisória: nova cor `divider` = secondary.100 e componente `AppDivider`.

## Divergências
- Tiles fechados no web: na imagem, padding 32, radio desenhado com 22 e rótulo a ~25 dele; aqui padding 24, radio 16 e
  rótulo a 8 (decisão 1). O rótulo fica ~20 pt mais à esquerda.
- Divisória renderiza #ECF2F8; secondary.100 renderiza #E6EEF6 (um pouco mais escura).
- Cabeçalho → conteúdo do painel: ~30 (web) e ~21 (mobile) na imagem; usados `xxl` (32) e `lg` (20).
- Textos ~3–6% mais estreitos na imagem (mesmo padrão das changes anteriores).
- Espaços entre linhas do resumo e entre seções ficam com a tela (não fazem parte dos componentes).

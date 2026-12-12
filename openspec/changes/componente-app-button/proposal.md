# Change: componente-app-button

## Por quê
O botão é o componente mais usado nas telas (Rent Now, Pagar, filtros, favoritos).
Ele também é o primeiro com texto, então esta change prepara os testes para carregar a fonte real.

## O que muda
- `test/flutter_test_config.dart`: carrega as fontes do `FontManifest.json` (Plus Jakarta Sans) antes dos
  testes, para que os goldens mostrem o texto de verdade.
- `AppButton` em `lib/design_system/components/app_button/`:
  - variantes `primary`, `secondary`, `minimal`;
  - tamanhos `small`, `medium`, `large` e `card` (botão do card de carro no web);
  - `leadingIcon` / `trailingIcon` e `AppButton.icon` (só ícone, exige `semanticLabel`);
  - estados enabled, hover, pressed, focused (anel só com foco por teclado), disabled (`onPressed: null`);
  - `expand` para ocupar a largura;
  - Enter e Espaço ativam o botão.
- Tokens novos (todos já existentes na paleta / espaçamento, nenhum valor inventado):
  - `cores.textDisabled` = secondary.200;
  - `componentes.botao`: `paddingHorizontalCard` = lg, `gapIcone` = xs, ícone e texto por tamanho, peso semibold.

## Medições (imagem 2x, página Button, referência Medium)
| Item | Medido | Token |
|---|---|---|
| Texto small/medium | "Label" ~29,5 pt de largura → 12 pt; haste ~1,33 pt | `caption` semibold |
| Texto large / card | "Label" ~39 pt, "Rent Now" ~73 pt → 16 pt | `body` semibold |
| Card responsivo ("Rental Now", 36 de altura) | ~12 pt, padding ~16 | igual ao `medium` |
| Padding horizontal card web | ~21 | `lg` (20) |
| Ícone small/medium | glifo ~15 | `iconSm` (16) |
| Ícone large | glifo ~17 | `iconMd` (20) |
| Gap ícone ↔ texto | ~8 | `xs` |

## Cores por estado (cores renderizadas mapeadas para a paleta)
| Variante | Enabled | Hover | Pressed | Focused | Disabled |
|---|---|---|---|---|---|
| primary | fundo primary | igual ao enabled | fundo primaryPressed | borda focusRing | fundo primaryDisabled |
| secondary | borda border, texto textMuted | borda borderHover, texto textPrimary | fundo surfacePressed, texto textPrimary | borda focusRing | borda borderSubtle, texto textDisabled |
| minimal | sem fundo, texto textMuted | fundo surface, texto textPrimary | fundo surfacePressed | borda focusRing, texto textPrimary | texto textDisabled |

## Divergências
- **Icon-only**: na imagem, small e medium medem ~32 e ~40 (o botão com texto mede ~29 e ~37). Decidido em 2026-12-12:
  quadrado com lado = altura do tamanho (28 / 36 / 52), alinhado aos outros botões e sem tokens novos.
- **Anel de foco**: primary aparece lilás (~#D8CCFE), secondary primary100 e minimal secondary200. Unificado em
  `focusRing` (primary100), conforme decisão 3 da change `fase1-tokens-car-rent`.
- **Hover do primary**: idêntico ao enabled na imagem. Mantido assim.
- Os ícones da página Button (balão de mensagem, seta) são marcadores do Figma; o golden usa `messageLinear` e
  `arrowDown1Linear` do catálogo.

## Fora do escopo
- Botões das telas com conteúdo próprio (ex.: favoritar no card) ficam para a change de cards.

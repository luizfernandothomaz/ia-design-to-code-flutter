# Change: componentes-formulario

## Por quê
O fluxo de pagamento (Billing Info, Rental Info, Payment Method, Confirmation e Rental Summary) usa campos,
seleção, radio, checkbox e cupom. Sem eles, a tela não pode ser construída só com o design system.

## O que muda
Componentes em `lib/design_system/components/`:
- `AppTextField` (`app_text_field/`): rótulo opcional, hint, fundo `muted` ou `surface` (campo dentro de painel
  muted, ex.: dados do cartão), conteúdo à direita opcional. Envolve o `TextField` num `Material` transparente,
  então funciona fora de `Scaffold`.
- `AppFieldFrame` + `AppFieldSize` + `AppFieldBackground` (`app_text_field/app_field_style.dart`): moldura comum
  (rótulo + caixa de 56) usada pelos campos.
- `AppSelectField` (`app_select_field/`): mostra valor ou hint e a seta `arrowDown1Linear`. Abrir lista ou calendário
  fica com a tela, via `onTap`.
- `AppPromoCodeField` (`app_promo_code_field/`): campo de cupom com a ação "Apply now" dentro; Enter também aplica.
- `AppRadio` + `AppRadioTone` (`app_radio/`): tom `primary` (Pick-Up, pagamento) e `info` (Drop-Off).
- `AppCheckbox`, `AppCheckboxBox`, `AppCheckboxTile` (`app_checkbox/`): caixa e linha de confirmação clicável inteira.

Tamanhos: `AppFieldSize.regular` = web (Payment); `AppFieldSize.compact` = mobile (Content > Responsive).

Tokens novos (todos da paleta ou do espaçamento existentes):
- cores `primarySoft` (primary.100) e `infoSoft` (info.100);
- `componentes.campoTexto`: paddings regular/compact, padding direito do select, gap do rótulo, estilos;
- `componentes.radio` e `componentes.checkbox`.

Testes: `test/helpers/golden.dart` (prancha comum dos goldens + `wrap` dos widget tests).

## Medições (PNG 2x)
| Item | Web (regular) | Mobile (compact) | Token |
|---|---|---|---|
| Altura do campo | 56 | 56 | `inputHeight` |
| Padding esquerdo | 32 | 24 | `xxl` / `xl` |
| Rótulo | "Name" 43 pt → 16 semibold | 14 semibold | `body` / `bodySmall` |
| Texto / hint | "Your name" 67 pt → 14 medium, cor secondary 300 | 12 medium | `bodySmall` / `caption` |
| Gap rótulo → campo | ~15 | – | `md` (16) |
| Seta do select | glifo ~11 → caixa 16; padding direito ~23 | – | `iconSm`, `xl` |
| Cupom | padding 32 nos dois lados; "Apply now" 16 | – | `xxl`, estilo do rótulo |
| Radio selecionado | 16, ponto 8, gap ~8 | 16 | `iconSm`, `xs`, `xs` |
| Rótulo do radio | "Pick - Up" 66 pt → 16 medium | 16 medium | `body` medium |
| Linha do checkbox | 56 de altura, padding 32, gap ~22, raio 10 | padding 16, gap 16 | `xxl`/`md`, `xl`/`md`, `input` |
| Caixa do checkbox | ~22 | ~15 | `iconMd` (20) / `iconSm` (16) |
| Texto do checkbox | 16 semibold | 12 semibold | `body` / `caption` |

## Decisões (2026-12-12)
1. Radio: 16 pt selecionado e não selecionado (na imagem o não selecionado mede ~22).
2. Anel do radio selecionado: tom 100 da cor (`primarySoft`, `infoSoft`). Na imagem é a cor com ~27% de
   opacidade; o tom 100 fica um pouco mais claro.
3. Checkbox marcado (não existe no Figma): fundo primary + ✓ branco desenhado, caixa 20 (web) e 16 (mobile).

## Divergências
- Texto do checkbox mede ~4% menos que 16 semibold (572 × 595 pt). Pode ser letter-spacing de -2%, que não está na
  página de tipografia. Mantido sem letter-spacing.
- Raio da caixa do checkbox: ~3 na imagem; usado `button` (4).
- Gap rótulo → campo: ~15 na imagem; usado `md` (16).
- O ✓ do checkbox é desenhado com `CustomPaint`: o `check` da Vuesax é um cursor de texto e o `tick-square` já
  inclui a caixa.
- Sem estados de foco, erro ou desabilitado nos campos: não aparecem no Figma.

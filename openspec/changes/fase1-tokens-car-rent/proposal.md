# Fase 1: tokens do design system Car Rent

## Por quê
O app precisa de tokens (cores, tipografia, espaçamento, raios) transcritos do Figma antes de existirem
componentes e telas. O `tokens.json` anterior tinha valores de exemplo.

## Fonte
`design/estilos/car-rent-system-design/` (Color Style, Typography, Button, Cards, Content, Icon/General).

## O que muda
- `design/estilos/tokens.json`: reescrito com paletas, cores semânticas, tipografia, espaçamento, raios e medidas de componentes.
- `lib/design_system/tokens/app_tokens.dart`: `AppPalette`, `AppColors`, `AppTextStyles`, `AppSpacing`, `AppRadius`, `AppSizes`.
- `lib/design_system/app_theme.dart`: `AppTheme.light` montado só com tokens; ligado no `main.dart`.
- `assets/fonts/`: Plus Jakarta Sans 400/500/600/700 (OFL) registrada no `pubspec.yaml`.
- `test/design_system/tokens/app_tokens_test.dart`: falha se o Dart e o JSON divergirem.

## Decisões aprovadas (2026-12-12)
1. Fonte única: Plus Jakarta Sans, empacotada (não `google_fonts`) para goldens determinísticos.
2. `#F6F7F9` (fundo de campos/telas) não existe nas paletas → token extra `surfaceMuted`.
3. Anel de foco do botão (lilás ~#D8CCFE na imagem) → `focusRing` = primary100.
4. `text-xs` com altura "Auto" → altura natural da fonte (`height: null`).
5. Alturas de botão: small 28, medium 36, large 52; botão de card 44.
6. Estados de botão: o tamanho **Medium** da página Button é a referência.
7. Escala de espaçamento 4/8/12/16/20/24/32/40/48; sem tokens de sombra.
8. Ícones: biblioteca Vuesax (Iconsax); forma de importar decidida na change de componentes.
9. Coração = error500; estrelas = warning500.

## Divergências com as imagens
- **Cores do PNG deslocadas na exportação**: toda cor renderizada difere do hex rotulado
  (ex.: #3563E9 → #437CEE, #1A202C → #222B3A). Usado sempre o hex do rótulo. Sugestão ao designer:
  exportar em sRGB sem conversão de perfil.
- **Nomes de tipografia duplicados no Figma**: text-lg (18 e 20), text-xl (24 e 32), text-2xl (36 e 40),
  text-3xl (40 e 72). Renomeados por papel: display, h1–h5, title, body, bodySmall, caption.
- **Página Button inconsistente entre tamanhos**: hover do Primary igual ao Enabled; Minimal com hover/pressed
  diferentes no Large (fundo primary100 / secondary300) e no Small/Medium (branco / primary100);
  Secondary Disabled do Small igual ao Enabled.
- **Brilho azul** no botão Large icon-only Enabled: tratado como artefato, sem token de sombra.
- **Alturas medidas** de botão (~29 / ~37 / 52) arredondadas para 28 / 36 / 52.

# Componente AppIcon

## Por quê
As telas usam 27 ícones da biblioteca Vuesax (estilos Linear e Bold). Telas só podem usar componentes
do design system, então os ícones entram por um componente único com catálogo fechado.

## Fonte
- SVGs extraídos da exportação Vuesax do Figma para `assets/icons/` (26 arquivos, 24x24, uma cor)
  com `scripts/extrair_icones_vuesax.py` (ver change `fase1-tokens-car-rent`).
- Tamanhos medidos em `design/telas/car-rent-web/` (PNG 2x).

## O que muda
- `pubspec.yaml`: `vector_graphics` + `vector_graphics_compiler` (transformer em `assets/icons/`).
- `lib/design_system/components/app_icon/`: `AppIcons` (enum, catálogo) e `AppIcon` (widget).
- Tokens de tamanho de ícone: `componentes.icone` no `tokens.json` → `AppSizes.iconSm/iconMd/iconLg`.
- Testes: paridade catálogo × pasta, widget test e golden.

## Decisões
- `vector_graphics` direto (sem `flutter_svg`): os SVGs são compilados no build, não há parse em runtime.
- Cor aplicada com `ColorFilter` `srcIn` (todos os ícones são monocromáticos). Cor padrão `AppColors.textPrimary`.
- Sem `semanticLabel` o ícone é decorativo (fora da árvore de semântica).

## Medidas (caixa do ícone; o desenho ocupa ~20–22pt dentro de 24)
| Uso | Medido | Token |
|---|---|---|
| Header web, sidebar, busca, filtro, troca, specs e coração do card web | 24 | `iconLg` |
| Estrelas de avaliação (detalhe web) | ~20 | `iconMd` |
| Seta dos campos de seleção | ~16 | `iconSm` |
| Specs do card mobile | ~14 → arredondado | `iconSm` |
| Coração do card mobile | ~18 → arredondado | `iconMd` |

## Divergências
- **Mobile** (decidido em 2026-12-12): specs do card (~14pt) e coração (~18pt) não batem com 16/20/24.
  Arredondados para `iconSm` (16) e `iconMd` (20), sem tokens novos: o repositório é projeto modelo
  e a escala curta facilita reaproveitar a estrutura em outros projetos.
- **Volante** ("Manual" nos cards) não existe na biblioteca Vuesax exportada; sem entrada no catálogo
  até o designer enviar o SVG.

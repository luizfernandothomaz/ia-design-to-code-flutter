# Change: tela-home

## Por quê
Primeira tela da Fase 1: a Home web (`design/telas/car-rent-web/HF - Home Car Rent.png`, frame 1440 × 2724). Ela usa os
cards, botões e radio já prontos, mas tem blocos sem componente no design system.

## O que muda
Componentes novos em `lib/design_system/components/`, cada um com widget test e golden:
- `AppLogo`: "MORENT" em h3 bold primary.
- `AppSearchField`: busca em pílula de 44 com lupa e filtro opcional.
- `AppIconButton`: botão redondo de 44 com borda e ícone; badge opcional (ponto `error` de 12).
- `AppAvatar`: foto redonda de 44.
- `AppTopBar`: logo, busca e ações, com borda inferior.
- `PromoBanner`: banner com título, texto, botão e foto; tons `info` e `primary`.
- `RentalPickerPanel` + `RentalPickerField`: Pick-Up / Drop-Off com radio e colunas separadas por linha.
- `AppLink`: texto clicável nos tons `primary` ("View All"), `muted` e `strong` (rodapé).
- `AppFooter`: logo, descrição, colunas de links, divisória e linha de copyright.

Alterações em componentes existentes:
- `AppButtonVariant.info` (fundo info, pressionado info.700, desabilitado info.200). O golden do catálogo ganhou essa
  linha e uma prancha maior.
- Correção no `AppButton`: sem `expand`, o botão ficava com a largura toda do pai quando este deixava a largura livre
  (ex.: `Column` alinhada à esquerda). Agora fica com a largura do conteúdo. Teste novo cobre o caso.
- `AppDivider.vertical()`.
- `AppRadius.fullAll`.

Tela: `lib/features/home/home/` (`home_screen.dart`, `home_mock.dart`) com imagens mock em `assets/mock/home/` (recortes do
PNG 2x, provisórios). Manifesto: `design/manifestos/home.yaml`.

Script: o `verificar.sh` acusava `AppColors.` como cor literal (o padrão `Colors\.` casava dentro do nome). Agora só pega
`Colors.` solto.

Tokens novos:
- cores `infoPressed` (info.700) e `infoDisabled` (info.200);
- `componentes`: `barraTopo`, `logo`, `busca`, `botaoIcone`, `avatar`, `banner`, `seletorRetirada`, `link`, `rodape`,
  `paginaWeb`. A única medida fora da escala é o controle de 44 (busca, botão redondo, avatar), a mesma altura do botão
  dos cards.

## Medições (PNG 2x, em pt)
| Bloco | Imagem | Implementado |
|---|---|---|
| Barra do topo | 124 (padding 40 + 44), margem 60 | 125,8 (linha do logo 44,8), margem 48 |
| Busca | 492 × 44, borda #ECF2F8, texto 14 medium secondary 400 | espaço livre × 44, `divider`, `bodySmall` `textMuted` |
| Botões redondos | 44, ícone 24 secondary 400, gap 20; badge ~11 #FF5C2D | 44, `iconLg` `textMuted`, `lg`; badge 12 `error` |
| Banners | 640 × 360, padding 24, título 32 semibold (1,5), texto 16 medium (1,5), botão 120 × 44 | metade da largura × 369, `xl`, h3/body (1,4), `AppButtonSize.card` |
| Pick-Up / Drop-Off | 582 × 132, padding 24/48, rótulo 16 bold, hint 12 medium, linhas 1 pt | igual (`xl`/`huge`, `body` bold, `caption`) |
| Botão de troca | 60 com brilho, 44 de cada lado | 52 (`AppButtonSize.large`), 48 de cada lado: painéis com 582 |
| Título de seção | 16 semibold secondary 300, recuo 20; "View All" 16 semibold primary | `body` semibold `textSecondary`, `lg`; `AppLink` |
| Ritmo vertical | seções a 32; antes do título ~50, depois ~28; grade 32; "Show more" a 64 | `xxl`; `huge` / `xxl`; `xxl`; `huge` |
| Cards | 304 × 388, 4 por linha, gap 32 | 312 × 388 (margem 48), gap `xxl` |
| Rodapé | 480; padding 60–80; títulos 20 semibold; links 16 medium #848484 | 435; `huge`; h5 semibold; `body` medium `textMuted` |

## Decisões (2026-12-12)
1. Componentes e tela na mesma change.
2. Imagens recortadas do PNG como mock até o designer exportar.
3. Volante: setting-2 no lugar (registrado no manifesto).
4. Medidas de layout arredondadas para a escala de espaçamento (sem tokens de layout medidos).
5. Cinzas neutros do rodapé nos tokens existentes (`textMuted`, `divider`).
6. Banners com h3 e body (altura de linha 1,4).
7. Nova variante `AppButtonVariant.info`.

## Divergências
Listadas em `design/manifestos/home.yaml` (`divergencias_conhecidas`).

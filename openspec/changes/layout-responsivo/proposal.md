# Change: layout-responsivo

## Por quê
As telas web foram desenhadas em 1440 e estouravam em janelas menores (notebook, tablet). Não há frames do Figma para
outras larguras, e as imagens mobile em `design/telas/car-rent-mobile/` são recortes de seções, sem nenhuma tela
montada.

## Decisões (2026-12-13)
1. **Mobile pausado** até o designer exportar as telas mobile inteiras (Home, Category, Detail, Payment, Dashboard em
   375). Nada de montar telas a partir dos recortes.
2. **Abaixo de 1440**, o layout web se ajusta sem inventar telas novas:
   - grades de cards perdem colunas quando o card ficaria abaixo de 304 (largura medida na Home web);
   - abaixo de 1280, colunas lado a lado empilham: Detail (painel embaixo da galeria), Payment (resumo em cima, mesma
     ordem do recorte mobile) e Dashboard (cards um embaixo do outro);
   - abaixo de 1024, a tela mantém 1024 e rola na horizontal, até existirem frames mobile/tablet;
   - 768 fica reservado como limite do layout compact (mobile).

## O que muda
- Tokens: `breakpoints` (`mobile` 768, `minimo` 1024, `largo` 1280) e `cardCarro.larguraMinima` 304, com paridade.
- Componentes (`app_layout/`, com teste e golden): `AppResponsiveGrid`, `AppMinWidth` e `AppLayout.isWide`.
- Home, Category e Detail usam `AppResponsiveGrid`; todas as telas usam `AppMinWidth`; Detail, Payment e Dashboard
  empilham abaixo de 1280.
- `test/features/layout_responsivo_test.dart`: as 5 telas em 1280, 1024, 768 e 400 sem estouro, e cada regra acima.
- Goldens em 1440 inalterados.

## Divergências
Os comportamentos abaixo de 1440 não vêm de imagem aprovada: são provisórios e devem ser revistos quando chegarem os
frames mobile/tablet. Registrado nos manifestos de cada tela.

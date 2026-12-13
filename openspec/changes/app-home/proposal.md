# Change: app-home

## Por quê
Ver a Home rodando no navegador (`flutter run`), além dos testes e do golden. O `lib/main.dart` ainda era o contador de
exemplo do Flutter.

## O que muda
- `lib/main.dart`: `MorentApp` com o tema do design system, sem a faixa de debug, abrindo direto na `HomeScreen` com
  `homeMock`.
- `test/widget_test.dart`: o teste do contador testava o exemplo que deixou de existir. Foi substituído por um teste que
  garante que o app abre na Home com `AppTheme.light`.

## Limitação conhecida
A Home foi desenhada só para 1440 de largura. Com janela de 1280 ou menos, a linha de baixo dos cards transborda (~9–12 pt
em 1280, ~60–75 pt em 1024). Comportamento em larguras menores ainda não tem imagem nem decisão: fica para uma change
própria. Para ver a tela como no design, rodar com a janela em 1440:
`flutter run -d chrome --web-browser-flag=--window-size=1440,900`.

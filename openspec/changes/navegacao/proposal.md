# Change: navegacao

## Por quê
As telas web abriam só pela rota digitada; nenhum botão levava a outra tela.

## O que muda
- `AppLogo.onTap` (semântica de link) e `AppTopBar.onLogoTap`, com testes.
- As telas recebem callbacks opcionais e não conhecem as rotas:
  - Home: `onLogo`, `onOpenCar(id)`, `onOpenCategory`;
  - Category: `onLogo`, `onOpenCar(id)`;
  - Detail: `onLogo`, `onOpenCar(id)`, `onOpenCategory`, `onRent`;
  - Payment e Dashboard: `onLogo`.
- `main.dart` liga cada callback a uma rota. O logo volta para a Home e limpa a pilha; as demais empilham (o botão
  voltar do navegador funciona).
- Testes: `test/features/navegacao_test.dart` (callbacks de cada tela) e fluxos no `test/widget_test.dart`
  (Home → Detail → Payment → logo → Home; Home → Category).
- Manifestos com a seção `navegacao`.

## Mapa
| De | Ação | Para |
|---|---|---|
| Todas | logo | Home |
| Home | "Rent Now" de um card | Detail |
| Home | "View All", "Show more car", botões dos banners | Category |
| Category | "Rent Now" de um card | Detail |
| Detail | "Rent Now" do painel | Payment |
| Detail | "Rent Now" de um card | Detail |
| Detail | "View All" | Category |

## Fora do escopo
- A Detail mostra sempre o mesmo carro (dados mock); o id do carro já chega no callback para quando houver dados reais.
- "Rent Now" da Payment fica sem destino (não há tela de confirmação no Figma).
- Itens do menu da Dashboard só mudam a seleção (não há outras telas admin).
- Links do rodapé, favoritos, notificações e configurações continuam sem ação.

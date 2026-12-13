# Change: validar-funcionalidade

## Por quê
Elementos apareciam como clicáveis e não faziam nada (ícones do topo, avatar, links do rodapé, seletores,
"Show All"…): callbacks vazios `() {}` passavam pelos testes sem ninguém perceber.

## O que muda
- Skill `.claude/skills/validar-funcionalidade`: inventário pela imagem e pelo código, classificação de cada
  elemento (navegação, estado local, dado mock, sem destino → perguntar) e lista de erros comuns.
- `test/features/funcionalidade_test.dart`: abre cada rota do `MorentApp`, toca pela semântica todo elemento
  que se apresenta como tocável e falha se nada mudar (rota, estado, texto ou conteúdo) ou se aparecer
  desabilitado. Exceções só pelo `interacoes_pendentes` do manifesto; pendente que passa a funcionar também
  falha (para sair da lista).
- `scripts/verificar.sh`: novo passo barra `() {}` / `(_) {}` em `lib/features` sem a marca
  `// interacao-pendente (manifesto)`.
- `MorentApp`: `initialRoute` e `navigatorObservers` (usados pelo teste).
- CLAUDE.md (regra 6 e checklist), `construir-tela` (passo 8) e `docs/PROCESSO.md`.

## Bugs que o teste achou e esta change corrige
- `AppButton` só com ícone (swap): a semântica excluía os filhos e perdia a ação de toque; leitor de tela
  não acionava o botão.
- `ReviewList` "Show All": dois alvos de toque para a mesma ação (área + link); a área sai da semântica.

## Levantamento (o que aparece e ainda não funciona)
Registrado em `interacoes_pendentes` de cada manifesto (102 itens em 5 telas):

| Grupo | Telas | Motivo |
|---|---|---|
| Topo: Filter, Favorites, Notifications, Settings, Profile | todas | destino sem design |
| Links do rodapé e legais (14) | Home, Category, Detail, Payment | páginas não existem |
| Seletores Locations / Date / Time | Home, Category, Payment, Dashboard | seletor sem design |
| Swap pick-up / drop-off | Home, Category | sem valores para trocar |
| Show more car | Category | sem design/mock da lista maior |
| Show All (reviews) | Detail | sem design da lista completa |
| Rent Now | Payment | tela de confirmação não existe |
| Apply now (cupom) | Payment | sem design do retorno |
| More, View All | Dashboard | menu e lista sem design |

## Fora do escopo
Implementar as ações pendentes: cada grupo vira change própria depois da decisão do usuário.

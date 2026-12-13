# Processo design → código: passo a passo

Objetivo: o app sempre igual ao Figma, e nenhuma entrega nova quebrando o que já funcionava.
Sem MCP do Figma: as imagens exportadas vivem no repositório e o git guarda o histórico.

## Visão geral

```
Figma ──export PNG──▶ design/telas  ──▶ [construir-tela] ──▶ tela + mock + testes + golden + manifesto
                          │                                              │
                 nova versão da imagem                                   ▼
                          └──▶ [diff-design] ──▶ relatório + responsáveis ──▶ change OpenSpec ──▶ implementar
                                                                                                  │
                                                         scripts/verificar.sh (TODOS os testes) ◀─┘
```

## Fase 0: preparar (uma vez)
1. Exportar do Figma a **página de estilos** → `design/estilos/estilos.png`.
2. Transcrever os estilos em `design/estilos/tokens.json` (o Claude faz a partir da imagem; você revisa).
3. Gerar `lib/design_system/tokens/` + `app_theme.dart` a partir do JSON.
4. Criar os **componentes base** (botão, campo, card, etc.) com widget test + golden cada um.
5. (Fase 2) Catálogo visual com Widgetbook para o designer conferir os componentes.
6. Colocar `CLAUDE.md` e `.claude/skills/` no repositório.

## Fase 1: linha de base do legado (uma vez por módulo)
7. Exportar todas as telas aprovadas do módulo → `design/telas/<modulo>/`.
8. Rodar a skill **de-para-legado**: cria manifestos, congela as telas atuais em golden tests e lista
   as divergências com o Figma. Resultado: `design/relatorios/de-para-<modulo>.md`.
9. Você prioriza as divergências; cada correção vira uma change do OpenSpec.

## Fase 2: tela nova
10. Designer aprova a tela → exporta PNG → commit `design(<tela>): nova tela [designer: Nome]`.
11. Skill **construir-tela**: monta a tela só com componentes/tokens, com mock, testes, golden e manifesto.
    Se faltar componente ou token, ela para e pergunta.
12. Skill **validar-funcionalidade**: todo elemento clicável da tela faz algo (navega, muda estado
    ou dado) ou fica em `interacoes_pendentes` do manifesto com motivo.
13. Você compara golden × Figma lado a lado e aprova.

## Fase 3: mudança de design numa tela existente
14. Designer altera o Figma → exporta com o MESMO nome → commit.
15. Skill **diff-design**: lista o que mudou, quem implementou a tela (nome, data, hora pelo git),
    quem é o designer, quais outras telas são afetadas, e gera a change do OpenSpec.
16. Você aprova a change → implementação → goldens atualizados só das telas listadas.

## Portão de qualidade (sempre, antes de subir para ambiente)
17. `scripts/verificar.sh`: analyze + proibição de estilo literal + manifesto obrigatório +
    proibição de callback vazio + TODOS os testes (inclui o teste de funcionalidade que toca tudo).
18. Na CI (GitHub Actions), o mesmo script roda em todo PR e bloqueia merge se falhar.
    Golden alterado no PR = revisor olha a imagem antes/depois.

## Como a regra "nada novo quebra o antigo" é garantida
- Golden test de cada tela e componente: qualquer mudança visual não planejada quebra o teste.
- Widget tests de comportamento por tela.
- Teste de funcionalidade: toca todo elemento clicável de cada rota e falha se nada acontecer.
- Atualização de golden só com filtro de pasta e só para telas listadas na change.
- CI rodando a suíte inteira, não só os testes da feature.

## Exemplo neste esqueleto
- Tela: `lib/features/auth/login/` (mock com estado padrão e erro)
- Testes: `test/features/auth/login/` (widget + golden)
- Manifesto: `design/manifestos/login.yaml`
- Change de exemplo gerada pelo diff: `openspec/changes/exemplo-design-login-20261212/`

## Decisões em aberto (para validar)
1. Tamanho de frame padrão do Figma (390x844?) e se testamos também tablet.
2. Golden com fonte real (pacote `alchemist`) ou fonte padrão de teste do Flutter.
3. Tokens: escritos à mão a partir do JSON ou gerados por script.
4. Onde guardar o nome do designer: só no manifesto, ou também na mensagem de commit (proposto: os dois).
5. Widgetbook agora ou depois.
6. CI: GitHub Actions? Qual o repositório?

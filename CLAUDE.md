# CLAUDE.md

## Fonte da verdade de design
- As imagens em `design/telas/**` (exportadas do Figma, PNG 2x) são a verdade. NÃO usar o MCP do Figma.
- `design/estilos/tokens.json` é a verdade de cores, tipografia, espaçamentos e raios.
- Toda tela tem um manifesto em `design/manifestos/<tela>.yaml`. Criou ou mexeu em tela → atualize o manifesto.

## Regras de UI (obrigatórias)
1. Telas usam SOMENTE componentes de `lib/design_system/components/` e tokens de `lib/design_system/tokens/`.
2. Proibido em `lib/features/**`: `Color(0x...)`, `Colors.*`, `TextStyle(` literal, `EdgeInsets` com número solto,
   `BorderRadius.circular(<número>)`. Use `AppColors`, `AppTextStyles`, `AppSpacing`, `AppRadius`.
3. Faltou um componente? PARE e proponha o componente novo no design system (com teste e golden) antes da tela.
4. Valor da imagem não bate com nenhum token? NÃO invente: liste a divergência e pergunte.
5. Dados sempre mockados nesta fase: cada tela tem `<tela>_mock.dart`. Nada de chamadas reais de API.
6. Se aparece como clicável, precisa funcionar. Proibido callback vazio (`() {}`) em `lib/features/**`.
   Sem destino aprovado? Pergunte; se ficar pendente, marque `// interacao-pendente (manifesto)` e
   registre em `interacoes_pendentes` do manifesto. Skill `validar-funcionalidade`.

## Regras de testes (não negociáveis)
- Todo componente e toda tela têm widget test e golden test.
- Uma feature nova NUNCA pode quebrar teste existente. Antes de concluir qualquer tarefa rode `scripts/verificar.sh`.
- Proibido rodar `flutter test --update-goldens` sem filtro. Atualize golden só da tela alterada
  (`flutter test --update-goldens test/features/<modulo>/<tela>/`) e só quando a mudança veio de uma nova imagem aprovada.
- Proibido apagar, pular (`skip:`) ou afrouxar teste para "ficar verde".

## Fluxo de trabalho (OpenSpec)
- Toda mudança passa por uma change em `openspec/changes/<id>/` (proposal → tasks → implementação → archive).
- Nova imagem de tela → usar a skill `diff-design`, que gera a change.
- Tela nova → usar a skill `construir-tela`.

## Antes de dizer "pronto"
- [ ] `scripts/verificar.sh` passou (analyze + todos os testes + goldens)
- [ ] Manifesto atualizado
- [ ] `validar-funcionalidade`: nada clicável sem ação (ou pendente registrado com motivo)
- [ ] Nenhum valor literal de estilo em `lib/features/**`
- [ ] Divergências com a imagem listadas na change, se houver

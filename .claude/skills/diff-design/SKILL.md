---
name: diff-design
description: Use quando uma nova versão de imagem de tela do Figma for adicionada em design/telas/. Compara com a versão anterior no git, lista as mudanças, informa o desenvolvedor que implementou a tela (nome, data, hora) e gera uma change do OpenSpec.
---

# Diff de design com rastreabilidade

Entrada: a imagem alterada (ex.: `design/telas/auth/login.png`), já commitada ou em staging.

## Passos
1. **Achar o manifesto** em `design/manifestos/` que referencia a imagem. Sem manifesto → tela nova → usar `construir-tela`.
2. **Recuperar a versão anterior** da imagem:
   `git show HEAD~1:<imagem> > /tmp/anterior.png` (ou o commit anterior em `git log --follow -- <imagem>`).
3. **Comparar** anterior × nova, olhando as duas imagens. Listar cada mudança como:
   | Área | Antes | Depois | Tipo (cor / espaçamento / texto / componente novo / removido / layout) | Token ou componente afetado |
   Opcional (fase 2): gerar imagem de diferença com ImageMagick `compare anterior.png nova.png diff.png` para apoiar.
4. **Rastrear responsáveis**: rodar `scripts/historico_tela.sh design/manifestos/<tela>.yaml`.
   - Desenvolvedor(es) que implementaram a tela: nome, e-mail, data e hora (git do CÓDIGO).
   - Quem subiu a imagem e designer: do commit da imagem e do campo `design.designer` do manifesto.
   Dev e designer são pessoas diferentes: nunca misturar.
5. **Avaliar impacto**: a mudança é só desta tela ou mexe em token/componente compartilhado?
   Se mexer em token/componente, listar TODAS as telas afetadas (buscar o componente nos manifestos)
   porque os goldens delas também vão mudar.
6. **Gerar a change do OpenSpec** em `openspec/changes/design-<tela>-<AAAAMMDD>/`:
   `proposal.md` (por quê + tabela de mudanças + responsáveis) e `tasks.md` (uma tarefa por mudança,
   mais "atualizar golden só de <tela>" e "rodar scripts/verificar.sh"). Modelo em
   `openspec/changes/exemplo-design-login-20261212/`.
7. **Salvar relatório** em `design/relatorios/diff-<tela>-<AAAAMMDD>.md`.
8. **Não implementar** ainda: apresentar o relatório e aguardar aprovação.

## Regras
- Golden só pode ser atualizado para telas listadas no relatório.
- Se algum teste de tela NÃO listada quebrar durante a implementação, parar: é regressão.

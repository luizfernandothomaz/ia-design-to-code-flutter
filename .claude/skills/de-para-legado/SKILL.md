---
name: de-para-legado
description: Use uma única vez por módulo para criar a linha de base do app legado: compara as telas atuais do app com as imagens atuais do Figma e registra as divergências.
---

# De-para inicial (legado × Figma)

Entrada: um módulo (ex.: `auth`) com imagens em `design/telas/<modulo>/`.

## Passos
1. Para cada imagem do módulo, localizar no código a tela que a implementa (buscar por textos visíveis,
   nome da rota, nome do arquivo). Se não achar, perguntar.
2. Criar o manifesto da tela (modelo `design/manifestos/login.yaml`).
3. Gerar o golden da tela ATUAL do app (como está hoje, com mock). Isso congela o comportamento atual:
   a partir daqui nada muda sem querer.
4. Comparar golden atual × imagem do Figma e listar divergências (mesma tabela da skill `diff-design`),
   classificando: **token** (cor/fonte/espaço fora do padrão), **componente** (widget próprio em vez do
   design system), **layout**, **conteúdo**.
5. Registrar em `divergencias_conhecidas` do manifesto e no relatório
   `design/relatorios/de-para-<modulo>.md` com um placar: telas alinhadas × com divergência.
6. Propor a ordem de correção (primeiro tokens e componentes compartilhados, depois telas),
   cada uma como change do OpenSpec. Não corrigir nada sem aprovação.

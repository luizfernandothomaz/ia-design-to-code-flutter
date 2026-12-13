---
name: validar-funcionalidade
description: Use ao terminar uma tela (depois de construir-tela ou diff-design), antes de abrir PR, ou quando pedirem para validar se os elementos de uma tela funcionam. Garante que tudo que aparece como clicável (botões, links, ícones, imagens, avatar, checkbox, radio, abas, seletores) faz algo, ou está registrado como pendente com motivo.
---

# Validar funcionalidade da tela

Regra: **se aparece na tela como tocável, precisa funcionar.** O que ainda não pode funcionar
(destino sem design, tela que não existe) fica registrado, com motivo, em vez de passar em branco.

Entrada: a tela (ex.: `home`) ou "todas".

## Como a regra é garantida (automático)
- `test/features/funcionalidade_test.dart` abre cada rota do app real (`MorentApp`), encontra pela
  semântica todo elemento que se apresenta como tocável e toca um por um. Falha se:
  - o toque não muda nada (nem navega, nem muda estado, texto ou conteúdo);
  - o elemento aparece como botão ou link mas está desabilitado (callback `null`).
  Exceção só se o rótulo estiver em `interacoes_pendentes` do manifesto. Se um pendente passar a
  funcionar, o teste também falha, para tirar da lista.
- `scripts/verificar.sh` (passo 4) barra callback vazio `() {}` / `(_) {}` em `lib/features`
  sem a marca `// interacao-pendente (manifesto)`.

## Passos
1. **Inventário pela imagem.** Liste todo elemento da imagem que o usuário vai achar que é clicável:
   ícones do topo (filtro, favoritos, notificações, config.), avatar, logo, links do rodapé, botões,
   "View All" / "Show more" / "Show All", cards, miniaturas, coração, checkbox, radio, seletores
   (cidade, data, hora), troca (swap), cupom, menus "...", itens de menu lateral, toggles.
2. **Inventário pelo código.** Rode `flutter test test/features/funcionalidade_test.dart` e compare
   com o passo 1. Elemento que está na imagem e não aparece no teste: não está exposto como tocável
   (falta `Semantics`/callback no componente) e precisa ser corrigido no design system.
3. **Classificar cada elemento** em uma ação:
   - **navegação**: rota existente (`main.dart`), via callback da tela (`onOpenX`);
   - **estado local**: marcar, selecionar, expandir, trocar, alternar (`setState` na tela);
   - **dado mock**: filtrar, buscar, carregar mais, aplicar cupom sobre o `<tela>_mock.dart`;
   - **sem destino**: não há tela ou design para o resultado. **PERGUNTE** ao usuário (não invente
     tela, diálogo ou mensagem): construir agora, feedback provisório ou registrar como pendente.
4. **Implementar** as ações decididas. Nenhuma tela usa `() {}`. Ação ainda sem destino aprovado:
   `onTap: () {}, // interacao-pendente (manifesto)` e registro no manifesto:
   ```yaml
   interacoes_pendentes:
     - "Notifications, new: tela de destino não existe no design"
   ```
   O texto antes do último `: ` é o rótulo exato que o teste mostra.
5. **Testar o efeito**, não só o callback: no widget test da tela, toque e confira o resultado
   (rota aberta, item marcado, lista maior, texto novo). O `funcionalidade_test` é a rede de
   segurança, não substitui esse teste.
6. **Manifesto**: seção `navegacao:` com as rotas e `interacoes_pendentes:` com o que falta.
7. **Verificar**: `scripts/verificar.sh` verde.

## Erros comuns (checar sempre)
- Ícones do topo (favoritos, notificações, configurações) e avatar com `() {}`.
- Links do rodapé e links legais sem destino.
- Busca que aceita texto mas não filtra nada; botão de filtro sem painel.
- Seletores (cidade, data, hora) com cara de dropdown que não abrem.
- Radio, checkbox ou toggle que não muda de estado (falta `setState`).
- "View All", "Show more", "Show All" que não carregam nem navegam.
- Botão principal ("Rent Now", "Pagar") sem próximo passo.
- Botão só com ícone sem ação na semântica (leitor de tela não consegue acionar).
- Dois alvos de toque para a mesma ação (área + link): um deles fica `excludeFromSemantics`.
- Componente desabilitado por engano (callback `null` na tela).
- Imagem ou miniatura que parece clicável e não seleciona.

## Saída
Tabela por tela: elemento → ação (navegação / estado / dado / pendente) → como foi testado.
Lista do que ficou pendente com o motivo e a pergunta feita ao usuário. Resultado do verificar.sh.

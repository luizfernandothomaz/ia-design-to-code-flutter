---
name: construir-tela
description: Use quando for criar uma tela Flutter nova a partir de uma imagem do Figma em design/telas/. Constrói só com componentes e tokens do design system, com dados mockados, testes e golden.
---

# Construir tela a partir da imagem

Entrada: caminho da imagem (ex.: `design/telas/auth/login.png`) e estados extras (`login--erro.png`).

## Passos
1. **Ler a imagem** e descrever a hierarquia: blocos de cima para baixo, textos, componentes visíveis.
2. **Mapear para o design system**: para cada elemento, dizer qual componente de
   `lib/design_system/components/` e quais tokens (`AppColors`, `AppTextStyles`, `AppSpacing`, `AppRadius`) usar.
   Medir espaçamentos aproximados na imagem (PNG 2x → dividir pixels por 2) e arredondar para o token mais próximo.
3. **PARAR e perguntar** se:
   - faltar componente (propor o componente novo primeiro, com teste e golden próprios);
   - uma cor/tamanho não bater com nenhum token (listar valor medido × token mais próximo).
4. **Mock**: criar `lib/features/<modulo>/<tela>/<tela>_mock.dart` com uma constante por estado/imagem.
5. **Tela**: criar `<tela>_screen.dart` recebendo o mock por parâmetro. Nada de valor literal de estilo.
   Dar `Key` aos elementos interativos.
6. **Testes**: widget test (elementos e estados) + golden test por estado, no tamanho do frame do Figma.
   Gerar os goldens só desta tela: `flutter test --update-goldens test/features/<modulo>/<tela>/`.
7. **Comparar** o golden gerado com a imagem do Figma lado a lado e listar diferenças visíveis.
   Corrigir ou registrar em `divergencias_conhecidas` do manifesto.
8. **Funcionalidade**: rodar a skill `validar-funcionalidade`. Tudo que aparece como clicável
   funciona ou fica em `interacoes_pendentes` do manifesto, com motivo e pergunta ao usuário.
9. **Manifesto**: criar/atualizar `design/manifestos/<tela>.yaml` (modelo: `login.yaml`).
10. **Verificar**: `scripts/verificar.sh`. Só concluir com tudo verde.

## Saída
Resumo com: componentes usados, tokens usados, componentes novos propostos, divergências, resultado do verificar.sh.

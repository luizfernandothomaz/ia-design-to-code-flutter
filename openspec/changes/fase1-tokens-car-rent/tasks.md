# Tarefas

- [x] Ler as imagens de `design/estilos/car-rent-system-design/` e medir botões, cards e campos
- [x] Listar tokens e componentes e tirar as dúvidas (aprovado em 2026-12-12)
- [x] Reescrever `design/estilos/tokens.json`
- [x] Gerar `lib/design_system/tokens/app_tokens.dart`
- [x] Gerar `lib/design_system/app_theme.dart` e usar no `main.dart`
- [x] Empacotar Plus Jakarta Sans e registrar no `pubspec.yaml`
- [x] Teste de paridade JSON × Dart
- [x] `scripts/verificar.sh` verde
- [ ] Próxima change (componentes): `test/flutter_test_config.dart` carregando a fonte para os goldens;
      componentes da lista com widget test + golden
- [x] Ícones: decidido em 2026-12-12 usar SVG exportado do Figma (não o pacote Iconsax),
      pré-compilado com vector_graphics, atrás de um `AppIcon` + catálogo `AppIcons`
- [x] 26 ícones extraídos para `assets/icons/` (estilo Linear/Bold, 24x24, sem moldura) a partir da
      exportação Vuesax, com `scripts/extrair_icones_vuesax.py`. Conferidos contra as telas.
      Correções de nome: Insight = `chart-1`, Reimburse = `empty-wallet-change`.
- [ ] Pendente: ícone de **volante** ("Manual" nos cards de carro) não existe na biblioteca Vuesax
      exportada. Pedir ao designer o SVG desse ícone direto da tela (24x24, uma cor).

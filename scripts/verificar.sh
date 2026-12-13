#!/usr/bin/env bash
# Portão único antes de qualquer subida. Roda TUDO: se algo antigo quebrar, falha.
set -euo pipefail

echo "1/5 analyze"
flutter analyze

echo "2/5 sem estilo literal nas telas"
if grep -rnE 'Color\(0x|(^|[^A-Za-z_])Colors\.|TextStyle\(|BorderRadius\.circular\([0-9]|EdgeInsets\.[a-z]+\([^)]*[0-9]' lib/features; then
  echo "ERRO: use tokens de lib/design_system/tokens em vez de valores literais." >&2
  exit 1
fi

echo "3/5 todo arquivo de tela tem manifesto"
for tela in $(find lib/features -name '*_screen.dart'); do
  grep -rqs "$tela" design/manifestos/ || { echo "ERRO: $tela sem manifesto em design/manifestos/" >&2; exit 1; }
done

echo "4/5 nada que aparece fica sem ação escondida"
# Callback vazio (() {} / (_) {}) faz o elemento parecer funcionar sem fazer nada.
# Só é aceito marcado como pendente e registrado em interacoes_pendentes do manifesto.
if grep -rnE '\(_?\) *\{ *\}' lib/features | grep -v 'interacao-pendente'; then
  echo "ERRO: callback vazio nas telas. Ligue a ação ou marque '// interacao-pendente (manifesto)'" >&2
  echo "      e registre em interacoes_pendentes do manifesto (skill validar-funcionalidade)." >&2
  exit 1
fi

echo "5/5 todos os testes (widget + golden + funcionalidade)"
flutter test

echo "OK: nada quebrou."

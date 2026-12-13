#!/usr/bin/env bash
# Portão único antes de qualquer subida. Roda TUDO: se algo antigo quebrar, falha.
set -euo pipefail

echo "1/4 analyze"
flutter analyze

echo "2/4 sem estilo literal nas telas"
if grep -rnE 'Color\(0x|(^|[^A-Za-z_])Colors\.|TextStyle\(|BorderRadius\.circular\([0-9]|EdgeInsets\.[a-z]+\([^)]*[0-9]' lib/features; then
  echo "ERRO: use tokens de lib/design_system/tokens em vez de valores literais." >&2
  exit 1
fi

echo "3/4 todo arquivo de tela tem manifesto"
for tela in $(find lib/features -name '*_screen.dart'); do
  grep -rqs "$tela" design/manifestos/ || { echo "ERRO: $tela sem manifesto em design/manifestos/" >&2; exit 1; }
done

echo "4/4 todos os testes (widget + golden)"
flutter test

echo "OK: nada quebrou."

#!/usr/bin/env bash
# Uso: scripts/historico_tela.sh design/manifestos/login.yaml
# Mostra quem implementou a tela no código (git) e quem subiu cada versão da imagem.
set -euo pipefail
manifesto="$1"

ler() { grep -E "^\s*$1:" "$manifesto" | head -1 | sed -E "s/^\s*$1:\s*//; s/\"//g"; }
imagem=$(ler padrao)
arquivos=$(awk '/^codigo:/{f=1;next} /^[a-z]/{f=0} f' "$manifesto" | grep -oE 'lib/[^ ]+\.dart' || true)

echo "== Versões da imagem ($imagem)"
git log --follow --date=format:'%d/%m/%Y %H:%M' --format='%h | %ad | subiu: %an | %s' -- "$imagem" || true

echo
echo "== Desenvolvedores que implementaram a tela (código)"
for f in $arquivos; do
  echo "-- $f"
  git log --follow --date=format:'%d/%m/%Y %H:%M' --format='%h | %ad | dev: %an <%ae> | %s' -- "$f" | head -5 || true
done

echo
echo "== Autor predominante por arquivo (git blame)"
for f in $arquivos; do
  [ -f "$f" ] || continue
  git blame --line-porcelain "$f" | grep '^author ' | sort | uniq -c | sort -rn | head -1 | sed "s|^|$f: |"
done

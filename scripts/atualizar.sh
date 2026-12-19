#!/usr/bin/env bash
# Baixa as versões atuais das fontes e mostra o que mudou em cada skill copiada.
# Não altera nada: revise o diff, verifique com o SkillSpector e só então copie.
set -euo pipefail
cd "$(dirname "$0")/.."
TMP=$(mktemp -d)
declare -A REPO=(
  [emilkowalski]="https://github.com/emilkowalski/skills skills"
  [impeccable]="https://github.com/pbakaus/impeccable .claude/skills"
  [anthropics]="https://github.com/anthropics/skills skills"
  [ecc]="https://github.com/affaan-m/everything-claude-code skills"
)
for k in "${!REPO[@]}"; do
  set -- ${REPO[$k]}
  git clone --depth 1 -q "$1" "$TMP/$k"
done
for fonte in $(find skills -name FONTE.md); do
  dir=$(dirname "$fonte"); nome=$(basename "$dir")
  url=$(grep -oE 'https://github.com/[^ ]+' "$fonte" | head -1)
  for k in "${!REPO[@]}"; do
    set -- ${REPO[$k]}
    if [ "$1" = "$url" ] && [ -d "$TMP/$k/$2/$nome" ]; then
      if diff -rq --exclude=FONTE.md "$TMP/$k/$2/$nome" "$dir" >/dev/null; then
        echo "igual:  $nome"
      else
        echo "MUDOU:  $nome  (nova versão em $TMP/$k/$2/$nome)"
      fi
    fi
  done
done
echo
echo "Para atualizar uma skill: rode 'skillspector scan <pasta-nova> --no-llm', copie por cima"
echo "(mantendo o FONTE.md), atualize o commit no FONTE.md e rode o catálogo."

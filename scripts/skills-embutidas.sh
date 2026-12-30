#!/usr/bin/env bash
# Traz para dentro do Kraken (plugin/skills/) as skills de outros projetos: clona numa pasta temporária,
# copia só o necessário, guarda a licença ao lado e apaga o clone. Rode de novo para atualizar.
# Uso: scripts/skills-embutidas.sh [--dry-run]
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"; S="$ROOT/plugin/skills"; REG="$S/kraken/EMBUTIDAS.md"
# projeto | pasta da skill no projeto | nome no Kraken | licença | autor
LISTA=$(grep -E '^\| `' "$REG" | sed -E 's/^\| *//; s/ *\|$//; s/ *\| */|/g; s/`//g')
if [ "${1:-}" = "--dry-run" ]; then printf '%s\n' "$LISTA"; exit 0; fi
command -v python3 >/dev/null 2>&1 && PY=python3 || PY=python
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
printf '%s\n' "$LISTA" | cut -d'|' -f2 | sort -u | while read -r repo; do
  git clone -q --depth 1 "https://github.com/$repo" "$T/${repo//\//__}"
done
printf '%s\n' "$LISTA" | while IFS='|' read -r nome repo pasta _; do
  o="$T/${repo//\//__}"; d="$S/$nome"; [ -f "$o/$pasta/SKILL.md" ] || { echo "✗ $nome: não achei $pasta em $repo"; exit 1; }
  rm -rf "$d"; cp -r "$o/$pasta" "$d"
  rm -rf "$d/evals" "$d/node_modules" "$d/modules/code-analysis/test" "$d/scripts/tests"
  case "$nome" in
    last30days) rm -rf "$d/assets" ;;                                   # fotos e música de exemplo (14 MB)
    agent-reach) mv "$d/SKILL_en.md" "$d/SKILL.md" ;;                   # a principal vem em chinês
  esac
  for l in LICENSE LICENSE-MIT NOTICE NOTICE.md THIRD_PARTY_NOTICES.md; do [ -f "$o/$l" ] && cp "$o/$l" "$d/"; done
  "$PY" "$ROOT/scripts/lib/adapta_skill.py" "$d" "$nome" "$repo" "$(git -C "$o" rev-parse HEAD)" "$S"
  echo "✓ $nome ($repo)"
done

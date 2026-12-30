#!/usr/bin/env bash
# Looks for secret-like strings in the files git tracks. Prints file:line only,
# never the value. Usage: scripts/scan-secrets.sh [repo-dir]. Exit 1 on a hit.
dir="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
PATTERN='(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{40,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|xox[baprs]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{35}'
hits=""
while IFS= read -r -d '' f; do
  [ -f "$dir/$f" ] || continue
  lines=$(grep -nIE -o "$PATTERN" "$dir/$f" 2>/dev/null | cut -d: -f1 | sort -un)
  for l in $lines; do hits="${hits}${f}:${l}\n"; done
done < <(git -C "$dir" ls-files -z)
if [ -n "$hits" ]; then
  echo "✗ Possíveis segredos encontrados (valores ocultos):"
  printf '%b' "$hits" | sed 's/^/  /'
  exit 1
fi
echo "✓ Nenhum segredo encontrado nos arquivos rastreados."

#!/usr/bin/env bash
# Updates Kraken itself, the projects in vendor/ and the Claude Code plugins.
# Usage: scripts/update.sh [--dry-run]
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY_RUN=0; [ "${1:-}" = "--dry-run" ] && DRY_RUN=1
. "$ROOT/scripts/lib/steps.sh"
cd "$ROOT" || exit 99
KRAKEN_LOG="${TMPDIR:-/tmp}/kraken-update.log"; : > "$KRAKEN_LOG" 2>/dev/null || KRAKEN_LOG=/dev/null
step 1 4 "Kraken"
if [ "$DRY_RUN" = 1 ]; then echo "  [dry-run] git pull --ff-only"
elif ! git rev-parse -q --verify '@{upstream}' >/dev/null 2>&1; then info "esta cópia não segue uma branch do GitHub: Kraken não atualizado"
elif git pull --ff-only >>"$KRAKEN_LOG" 2>&1; then ok "Kraken atualizado ($(git log -1 --format='%h, %cs'))"
else ko "Kraken não atualizado" "sem internet ou com mudanças suas nesta pasta; nada foi perdido · peça ao Claude para ver o log: $KRAKEN_LOG"; fi
step 2 4 "Projetos em vendor/"
run "submodules atualizados" git submodule update --remote --merge
step 3 4 "Plugins do Claude Code"
run "marketplaces" "$CLAUDE_BIN" plugin marketplace update
for p in superpowers hyperframes diagram-design taste-skill ui-ux-pro-max kraken; do run "plugin $p" "$CLAUDE_BIN" plugin update "$p"; done
step 4 4 "O que mudou"
if [ "$DRY_RUN" = 1 ]; then echo "  [dry-run] git submodule summary"; else git submodule summary; fi
echo "Reinicie o Claude Code para carregar as versões novas dos plugins."
echo "Para guardar as novas versões no Kraken: git add vendor && git commit -m 'chore: update vendor'"
summary
exit "$KRAKEN_FAILS"

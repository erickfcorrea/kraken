#!/usr/bin/env bash
# Updates the six projects and the Claude Code plugins.
# Usage: scripts/update.sh [--dry-run]
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY_RUN=0; [ "${1:-}" = "--dry-run" ] && DRY_RUN=1
. "$ROOT/scripts/lib/steps.sh"
cd "$ROOT" || exit 99
KRAKEN_LOG="${TMPDIR:-/tmp}/kraken-update.log"; : > "$KRAKEN_LOG" 2>/dev/null || KRAKEN_LOG=/dev/null
step 1 3 "Projetos em vendor/"
run "submodules atualizados" git submodule update --remote --merge
step 2 3 "Plugins do Claude Code"
run "marketplaces" "$CLAUDE_BIN" plugin marketplace update
for p in superpowers hyperframes diagram-design taste-skill ui-ux-pro-max kraken; do run "plugin $p" "$CLAUDE_BIN" plugin update "$p"; done
step 3 3 "O que mudou"
if [ "$DRY_RUN" = 1 ]; then echo "  [dry-run] git submodule summary"; else git submodule summary; fi
echo "Reinicie o Claude Code para carregar as versões novas dos plugins."
echo "Para guardar as novas versões no Kraken: git add vendor && git commit -m 'chore: update vendor'"
summary
exit "$KRAKEN_FAILS"

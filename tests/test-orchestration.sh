#!/usr/bin/env bash
# Orchestrator: catalog, router, boot text and worker agents.
. "$(dirname "$0")/lib.sh"
CAT=plugin/skills/kraken/CATALOGO.md
assert_file "$CAT"
rows=$(grep -c '^| ' "$CAT" 2>/dev/null || echo 0)
[ "$rows" -ge 55 ] && pass "catalog has $rows rows" || fail "catalog has only $rows rows (want >= 55)"

# every skill of the six tools that a user of this conversation can call is in the catalog
for s in vendor/superpowers/skills/*/; do n=$(basename "$s"); assert_contains "$CAT" "superpowers:$n"; done
for s in vendor/hyperframes/skills/*/; do n=$(basename "$s"); [ "$n" = community ] && continue; assert_contains "$CAT" "hyperframes:$n"; done
for c in vendor/diagram-design/commands/*.md; do n=$(basename "$c" .md); assert_contains "$CAT" "diagram-design:$n"; done
for p in vendor/openmontage/pipeline_defs/*.yaml; do n=$(basename "$p" .yaml); [ "$n" = framework-smoke ] && continue; assert_contains "$CAT" "\`$n\`"; done
assert_contains "$CAT" "paperclip-converting-plans-to-tasks"

# no invented names: every tool:skill named in the catalog exists on disk
while read -r ref; do
  tool=${ref%%:*}; name=${ref#*:}
  case "$tool" in
    superpowers) [ -d "vendor/superpowers/skills/$name" ];;
    hyperframes) [ -d "vendor/hyperframes/skills/$name" ];;
    diagram-design) [ -d "vendor/diagram-design/skills/$name" ] || [ -f "vendor/diagram-design/commands/$name.md" ];;
    kraken) [ -d "plugin/skills/$name" ] || [ -f "plugin/agents/$name.md" ];;
    *) true;;
  esac && pass "exists: $ref" || fail "catalog names unknown $ref"
done < <(grep -oE '\b(superpowers|hyperframes|diagram-design|kraken):[a-z0-9-]+' "$CAT" | sort -u)

# router: analyse every request, announce a plan, use the catalog
R=plugin/skills/kraken/SKILL.md
assert_contains "$R" "CATALOGO.md"
assert_contains "$R" "Plano:"
assert_contains "$R" "Combinações"
B=plugin/skills/kraken/BOOT.md
assert_contains "$B" "todo pedido"
assert_contains "$B" "Plano:"
n=$(wc -l < "$B"); [ "$n" -le 40 ] && pass "BOOT.md $n lines" || fail "BOOT.md too long ($n)"
out=$(sh plugin/hooks/session-start); printf '%s' "$out" | "$(. scripts/lib/steps.sh; python_bin)" -c 'import json,sys; json.load(sys.stdin)' && pass "hook JSON still valid" || fail "hook JSON invalid"

# specialists point at the tools they were missing
assert_contains plugin/skills/kraken-video/SKILL.md "hyperframes:slideshow"
assert_contains plugin/skills/kraken-video/SKILL.md "character-animation"
assert_contains plugin/skills/kraken-diagramas/SKILL.md "diagram-design:profile"
assert_contains plugin/skills/kraken-operacoes/SKILL.md "paperclip-converting-plans-to-tasks"
assert_contains plugin/skills/kraken-dev/SKILL.md "Tamanho do pedido"

# worker agents
for a in kraken-revisor kraken-qa-visual kraken-redator; do
  f=plugin/agents/$a.md; assert_file "$f"
  assert_contains "$f" "name: $a"; assert_contains "$f" "description:"; assert_contains "$f" "tools:"
done
grep -E '^tools:.*\b(Edit|Write)\b' plugin/agents/kraken-revisor.md >/dev/null && fail "revisor must be read-only" || pass "revisor is read-only"
assert_contains plugin/agents/kraken-revisor.md "model: opus"

# superpowers comes from the vendored copy's own marketplace
FAKE="$ROOT/tests/fixtures/fake-claude"
out=$(KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1)
case "$out" in *"plugin install superpowers@superpowers-dev"*) pass "setup installs superpowers@superpowers-dev";; *) fail "setup does not install superpowers@superpowers-dev";; esac
case "$out" in *"marketplace add $ROOT/vendor/superpowers"*) pass "local superpowers marketplace";; *) fail "superpowers marketplace is not vendor/superpowers";; esac
out=$(KRAKEN_FAKE_PLUGINS="superpowers@anthropic-plugin-directory" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1)
case "$out" in *"claude plugin uninstall superpowers@anthropic-plugin-directory"*) pass "hint to switch to the vendored superpowers";; *) fail "no switch hint for another superpowers";; esac
if command -v pwsh >/dev/null 2>&1; then
  out=$(KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/setup.ps1 -DryRun 2>&1)
  case "$out" in *"superpowers@superpowers-dev"*) pass "ps1 installs superpowers-dev";; *) fail "ps1 does not install superpowers-dev";; esac
  out=$(KRAKEN_FAKE_PLUGINS="superpowers@anthropic-plugin-directory" KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/setup.ps1 -DryRun 2>&1)
  case "$out" in *"claude plugin uninstall superpowers@anthropic-plugin-directory"*) pass "ps1 switch hint";; *) fail "ps1 no switch hint";; esac
fi
finish

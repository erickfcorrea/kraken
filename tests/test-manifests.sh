#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
assert_file .claude-plugin/marketplace.json
assert_file plugin/.claude-plugin/plugin.json
if [ -f plugin/.claude-plugin/plugin.json ] && [ -f .claude-plugin/marketplace.json ]; then
  out=$(node -e '
    const p=require("./plugin/.claude-plugin/plugin.json"), m=require("./.claude-plugin/marketplace.json");
    const e=[];
    if(p.name!=="kraken")e.push("plugin name");
    if(p.license!=="MIT")e.push("license");
    if(!/^\d+\.\d+\.\d+$/.test(p.version||""))e.push("version");
    if(p.repository!=="https://github.com/erickfcorrea/kraken")e.push("repository");
    if(m.name!=="kraken")e.push("marketplace name");
    if(!m.plugins||m.plugins[0].name!=="kraken"||m.plugins[0].source!=="./plugin")e.push("marketplace source");
    console.log(e.join(","));' 2>&1)
  [ -z "$out" ] && pass "manifest fields" || fail "manifest fields: $out"
fi
CLAUDE_BIN="${KRAKEN_CLAUDE_BIN:-claude}"
if command -v "$CLAUDE_BIN" >/dev/null 2>&1 && [ "$CLAUDE_BIN" = claude ]; then
  for target in .claude-plugin/marketplace.json plugin; do
    if claude plugin validate "$target" >/tmp/kraken-validate.txt 2>&1; then pass "validate $target"; else fail "validate $target: $(tail -3 /tmp/kraken-validate.txt)"; fi
  done
else
  echo "  skip claude plugin validate (claude CLI not found)"
fi
finish

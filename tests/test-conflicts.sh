#!/usr/bin/env bash
# Doctor warns about plugins known to override the Kraken/Superpowers flow.
. "$(dirname "$0")/lib.sh"
FAKE="$ROOT/tests/fixtures/fake-claude"
ALL="superpowers@superpowers-dev hyperframes@hyperframes diagram-design@diagram-design taste-skill@taste-skill ui-ux-pro-max@ui-ux-pro-max-skill kraken@kraken"
out=$(KRAKEN_FAKE_PLUGINS="$ALL vercel@claude-plugins-official" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/doctor.sh 2>&1)
case "$out" in *"claude plugin disable vercel@claude-plugins-official"*) pass "warns about vercel";; *) fail "no vercel warning";; esac
case "$out" in *"✗ plugin vercel"*|*"✗ vercel"*) fail "vercel counted as failure";; *) pass "vercel is a note, not a failure";; esac
out=$(KRAKEN_FAKE_PLUGINS="$ALL" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/doctor.sh 2>&1)
case "$out" in *"plugin disable vercel"*) fail "warns without vercel";; *) pass "silent without vercel";; esac
if command -v pwsh >/dev/null 2>&1; then
  out=$(KRAKEN_FAKE_PLUGINS="$ALL vercel@claude-plugins-official" KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/doctor.ps1 2>&1)
  case "$out" in *"claude plugin disable vercel@claude-plugins-official"*) pass "ps1 warns about vercel";; *) fail "ps1 no vercel warning";; esac
fi
finish

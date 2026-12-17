#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
FAKE="$ROOT/tests/fixtures/fake-claude"
tmp="$(mktemp -d)/kraken com espaco"
mkdir -p "$tmp" && cp -R scripts .claude-plugin plugin .gitmodules "$tmp/" 2>/dev/null
run_sh() { (cd "$tmp" && KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh "$@" 2>&1); }
expect() { # label, output, text
  case "$2" in *"$3"*) pass "$1";; *) fail "$1: missing '$3'";; esac; }
expect_not() { case "$2" in *"$3"*) fail "$1: unexpected '$3'";; *) pass "$1";; esac; }
assert_file scripts/setup.sh
assert_file scripts/setup.ps1

out=$(run_sh --dry-run)
i=0; last=0; ordered=1
for s in "Pré-requisitos" "Submodules" "Plugins do Claude Code" "yt-dlp" "OpenMontage" "Paperclip" "HyperFrames" "Doctor"; do
  i=$((i+1)); pos=$(printf '%s\n' "$out" | grep -n "\[$i/8\] $s" | head -1 | cut -d: -f1)
  if [ -z "$pos" ] || [ "$pos" -lt "$last" ]; then ordered=0; fi; last=${pos:-0}
done
[ "$ordered" -eq 1 ] && pass "8 steps in order" || fail "8 steps in order"
expect "submodule command" "$out" "git submodule update --init --recursive"
expect "dry-run marker" "$out" "[dry-run]"
expect "installs superpowers" "$out" "plugin install superpowers@claude-plugins-official"
expect "local kraken marketplace path with space" "$out" "kraken com espaco"

out=$(run_sh --dry-run --sem-pesados)
expect_not "--sem-pesados skips Paperclip" "$out" "paperclipai"
expect_not "--sem-pesados skips OpenMontage deps" "$out" "requirements.txt"

out=$(cd "$tmp" && KRAKEN_FAKE_MISSING=python KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1); code=$?
expect "missing python reported" "$out" "✗ python"
expect "later steps still run" "$out" "[8/8] Doctor"
[ "$code" -ge 1 ] && pass "exit code counts failures ($code)" || fail "exit code should be >=1, got $code"

out=$(cd "$tmp" && KRAKEN_FAKE_MARKETPLACES="claude-plugins-official hyperframes diagram-design kraken" \
      KRAKEN_FAKE_PLUGINS="superpowers@claude-plugins-official hyperframes@hyperframes diagram-design@diagram-design kraken@kraken" \
      KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1)
expect_not "idempotent: no marketplace add" "$out" "marketplace add"
expect_not "idempotent: no plugin install" "$out" "plugin install"

out=$(cd "$tmp" && KRAKEN_FAKE_PLUGINS="superpowers@anthropic-plugin-directory" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1)
expect_not "superpowers from another marketplace is kept" "$out" "plugin install superpowers@"

out=$(cd "$tmp" && KRAKEN_FAKE_MISSING=pnpm KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1); code=$?
expect "missing pnpm is only a note" "$out" "pnpm ausente (opcional"
expect_not "no corepack attempt (needs admin on Windows)" "$out" "corepack enable"
[ "$code" -eq 0 ] && pass "missing pnpm does not fail setup" || fail "missing pnpm made exit $code"

if command -v pwsh >/dev/null 2>&1; then
  out=$(cd "$tmp" && KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/setup.ps1 -DryRun 2>&1)
  out2=$(cd "$tmp" && KRAKEN_FAKE_MISSING=pnpm KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/setup.ps1 -DryRun 2>&1); code=$?
  expect "ps1: missing pnpm is only a note" "$out2" "pnpm ausente (opcional"
  [ "$code" -eq 0 ] && pass "ps1: missing pnpm does not fail" || fail "ps1: missing pnpm exit $code"
  expect "ps1: submodule command" "$out" "git submodule update --init --recursive"
  expect "ps1: 8th step" "$out" "[8/8] Doctor"
  out=$(cd "$tmp" && KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/setup.ps1 -DryRun -SemPesados 2>&1)
  expect_not "ps1: -SemPesados skips Paperclip" "$out" "paperclipai"
  out=$(cd "$tmp" && KRAKEN_FAKE_MISSING=python KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/setup.ps1 -DryRun 2>&1); code=$?
  expect "ps1: missing python reported" "$out" "✗ python"
  [ "$code" -ge 1 ] && pass "ps1 exit code ($code)" || fail "ps1 exit code should be >=1"
  out=$(cd "$tmp" && KRAKEN_FAKE_MARKETPLACES="claude-plugins-official hyperframes diagram-design kraken" \
      KRAKEN_FAKE_PLUGINS="superpowers@x hyperframes@hyperframes diagram-design@diagram-design kraken@kraken" \
      KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/setup.ps1 -DryRun 2>&1)
  expect_not "ps1 idempotent" "$out" "plugin install"
else
  echo "  skip pwsh checks (pwsh not found)"
fi
finish

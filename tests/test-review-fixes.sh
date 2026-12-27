#!/usr/bin/env bash
# Regression tests for the final review findings.
. "$(dirname "$0")/lib.sh"

# 1. executable bit in git (macOS/Linux run these files directly)
for f in plugin/hooks/run-hook.cmd plugin/hooks/session-start tests/fixtures/fake-claude scripts/setup.sh scripts/doctor.sh scripts/update.sh scripts/scan-secrets.sh; do
  mode=$(git ls-files -s "$f" | cut -d' ' -f1)
  [ "$mode" = "100755" ] && pass "$f is executable in git" || fail "$f mode $mode (want 100755)"
done

# 2. the log keeps every step (append, not overwrite)
log=$(mktemp)
( DRY_RUN=0; . scripts/lib/steps.sh; KRAKEN_LOG="$log"; run "a" echo first-step >/dev/null; run "b" echo second-step >/dev/null )
grep -q first-step "$log" && grep -q second-step "$log" && pass "run appends to the log" || fail "run overwrites the log"

# 3 + 8. KRAKEN_HOME persisted for bash, zsh and login shells; idempotent; safe with & in path
h=$(mktemp -d)
( . scripts/lib/steps.sh; HOME="$h" persist_kraken_home "/tmp/a & b|c"; HOME="$h" persist_kraken_home "/tmp/a & b|c" )
for rc in .bashrc .zshrc .profile; do
  n=$(grep -c '^export KRAKEN_HOME=' "$h/$rc" 2>/dev/null || echo 0)
  [ "$n" = 1 ] && pass "$rc has KRAKEN_HOME once" || fail "$rc has KRAKEN_HOME $n times"
  grep -qF 'export KRAKEN_HOME="/tmp/a & b|c"' "$h/$rc" 2>/dev/null && pass "$rc keeps the exact path" || fail "$rc path mangled"
done
ls "$h"/*.bak >/dev/null 2>&1 && fail "left .bak files" || pass "no .bak files"

# 4. yt-dlp lives in Kraken's own tools venv (PEP 668 safe); skill calls that binary
FAKE="$ROOT/tests/fixtures/fake-claude"
out=$(KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1)
case "$out" in *".tools-venv"*) pass "setup creates the tools venv";; *) fail "setup does not use .tools-venv";; esac
case "$out" in *"pip install --user"*) fail "setup still uses pip --user";; *) pass "no pip --user";; esac
assert_contains plugin/skills/kraken-video/SKILL.md ".tools-venv"
assert_contains .gitignore ".tools-venv/"

# 5. router skill quotes KRAKEN_HOME and runs doctor through bash
assert_contains plugin/skills/kraken/SKILL.md 'bash "${KRAKEN_HOME}/scripts/doctor.sh"'

# 6. optional steps never count as failures
res=$( DRY_RUN=0; . scripts/lib/steps.sh; KRAKEN_LOG=/dev/null; try_optional "piper" false >/dev/null; echo "$KRAKEN_FAILS" )
[ "$res" = 0 ] && pass "optional failure is not counted" || fail "optional failure counted ($res)"
assert_not_contains scripts/setup.ps1 "Invoke-Step 'Piper"

# 7. doctor respects a light install
pc_empty=$(mktemp -d)
out=$(KRAKEN_SKIP_HEAVY=1 KRAKEN_PAPERCLIP_HOME="$pc_empty" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/doctor.sh 2>&1)
case "$out" in *"✗ Paperclip"*|*"✗ OpenMontage"*) fail "light install flags skipped tools";; *) pass "light install: skipped tools not flagged";; esac
if command -v pwsh >/dev/null 2>&1; then
  out=$(KRAKEN_SKIP_HEAVY=1 KRAKEN_PAPERCLIP_HOME="$(cygpath -w "$pc_empty" 2>/dev/null || echo "$pc_empty")" KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/doctor.ps1 2>&1)
  case "$out" in *"✗ Paperclip"*|*"✗ OpenMontage"*) fail "ps1 light install flags skipped tools";; *) pass "ps1 light install ok";; esac
fi

# 9. no personal names in tracked docs
name="Eri""ck"; hits=$(git grep -l -w "$name" -- ':!vendor' || true)
[ -z "$hits" ] && pass "no personal first name tracked" || fail "personal name in: $hits"

# 10. MIT permission notice travels with the copied hook
assert_contains plugin/hooks/LICENSE.run-hook.txt "Permission is hereby granted"
assert_contains plugin/hooks/LICENSE.run-hook.txt "Copyright (c) 2025 Jesse Vincent"
assert_contains THIRD_PARTY_NOTICES.md "plugin/hooks/LICENSE.run-hook.txt"
# every plugin the setup installs is also updated, on both systems
for p in superpowers hyperframes diagram-design taste-skill ui-ux-pro-max kraken; do
  grep -qE "^for p in .*\b$p\b" scripts/update.sh && pass "update.sh updates $p" || fail "update.sh skips $p"
  grep -qE "^foreach .*'$p'" scripts/update.ps1 && pass "update.ps1 updates $p" || fail "update.ps1 skips $p"
done
# Superpowers' plan execution already ends with a whole-branch review
assert_contains plugin/skills/kraken-dev/SKILL.md "não peça outra"
assert_contains scripts/setup.sh "umask 022; exec npx"

finish

#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
FAKE="$ROOT/tests/fixtures/fake-claude"
for f in doctor.sh doctor.ps1 update.sh update.ps1; do assert_file "scripts/$f"; done
out=$(KRAKEN_FAKE_MISSING=ffmpeg KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/doctor.sh 2>&1); code=$?
case "$out" in *"✗ ffmpeg"*) pass "doctor flags missing ffmpeg";; *) fail "doctor did not flag ffmpeg";; esac
[ "$code" -ge 1 ] && pass "doctor exit >=1" || fail "doctor exit $code"
case "$out" in *"✗ plugin superpowers"*) pass "doctor flags missing plugin";; *) fail "doctor did not flag plugin";; esac
case "$out" in *"✓ submodule superpowers"*) pass "doctor sees submodules";; *) fail "doctor submodule check";; esac
pc_empty=$(mktemp -d); pc_done=$(mktemp -d); mkdir -p "$pc_done/instances/default"; echo '{}' > "$pc_done/instances/default/config.json"
out=$(KRAKEN_PAPERCLIP_HOME="$pc_done" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/doctor.sh 2>&1)
case "$out" in *"✓ Paperclip configurado"*) pass "doctor: configured paperclip";; *) fail "doctor: configured paperclip not seen";; esac
out=$(KRAKEN_PAPERCLIP_HOME="$pc_empty" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/doctor.sh 2>&1)
case "$out" in *"✗ Paperclip não configurado"*) pass "doctor: missing paperclip config";; *) fail "doctor: missing paperclip config not flagged";; esac
out=$(KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/update.sh --dry-run 2>&1)
for c in "git submodule update --remote --merge" "plugin marketplace update" "plugin update kraken"; do
  case "$out" in *"$c"*) pass "update: $c";; *) fail "update missing: $c";; esac
done
if command -v pwsh >/dev/null 2>&1; then
  out=$(KRAKEN_FAKE_MISSING=ffmpeg KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/doctor.ps1 2>&1); code=$?
  case "$out" in *"✗ ffmpeg"*) pass "ps1 doctor flags ffmpeg";; *) fail "ps1 doctor ffmpeg";; esac
  [ "$code" -ge 1 ] && pass "ps1 doctor exit >=1" || fail "ps1 doctor exit $code"
  out=$(KRAKEN_PAPERCLIP_HOME="$(cygpath -w "$pc_done" 2>/dev/null || echo "$pc_done")" KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/doctor.ps1 2>&1)
  case "$out" in *"✓ Paperclip configurado"*) pass "ps1 doctor: configured paperclip";; *) fail "ps1 doctor: configured paperclip not seen";; esac
  case "${OSTYPE:-}" in msys*|cygwin*)
    np=$(pwsh -NoProfile -Command "Import-Module ./scripts/lib/Steps.psm1; Get-NpxPath" 2>&1)
    case "$np" in *.cmd) pass "Get-NpxPath returns npx.cmd on Windows (Start-Process needs a Win32 file)";; *) fail "Get-NpxPath returned '$np'";; esac;;
  esac
  out=$(KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/update.ps1 -DryRun 2>&1)
  case "$out" in *"git submodule update --remote --merge"*) pass "ps1 update";; *) fail "ps1 update";; esac
fi
finish

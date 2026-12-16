#!/usr/bin/env bash
# Tiny assertion helpers shared by every test file.
FAILS=0
pass() { printf '  ok   %s\n' "$1"; }
fail() { printf '  FAIL %s\n' "$1"; FAILS=$((FAILS + 1)); }
assert_file() { if [ -f "$1" ]; then pass "file $1"; else fail "missing file $1"; fi; }
assert_dir() { if [ -d "$1" ]; then pass "dir $1"; else fail "missing dir $1"; fi; }
assert_contains() { if [ -f "$1" ] && grep -qF -- "$2" "$1"; then pass "$1 contains '$2'"; else fail "$1 lacks '$2'"; fi; }
assert_not_contains() { if [ -f "$1" ] && grep -qF -- "$2" "$1"; then fail "$1 must not contain '$2'"; else pass "$1 has no '$2'"; fi; }
finish() { [ "$FAILS" -eq 0 ] && echo "  PASS" || echo "  $FAILS failure(s)"; exit "$FAILS"; }
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT" || exit 99

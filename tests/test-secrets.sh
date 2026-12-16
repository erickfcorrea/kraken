#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
assert_file scripts/scan-secrets.sh
assert_file scripts/ScanSecrets.ps1
token="ghp_$(printf 'a%.0s' $(seq 1 36))"
mk_repo() { d=$(mktemp -d); git -C "$d" init -q; echo "$1" > "$d/conf.txt"; git -C "$d" add conf.txt; echo "$d"; }
dirty=$(mk_repo "token=$token"); clean=$(mk_repo "hello")
out=$(bash scripts/scan-secrets.sh "$dirty" 2>&1); code=$?
[ "$code" -eq 1 ] && pass "dirty repo exits 1" || fail "dirty repo exit=$code"
case "$out" in *"conf.txt:1"*) pass "reports file:line";; *) fail "no file:line in: $out";; esac
case "$out" in *"$token"*) fail "leaked the secret value";; *) pass "does not print the secret";; esac
bash scripts/scan-secrets.sh "$clean" >/dev/null 2>&1 && pass "clean repo exits 0" || fail "clean repo flagged"
bash scripts/scan-secrets.sh "$ROOT" >/dev/null 2>&1 && pass "kraken itself is clean" || fail "kraken has secret-like strings: $(bash scripts/scan-secrets.sh "$ROOT" 2>&1 | head -3)"
if command -v pwsh >/dev/null 2>&1; then
  out=$(pwsh -NoProfile -File scripts/ScanSecrets.ps1 "$(cygpath -w "$dirty" 2>/dev/null || echo "$dirty")" 2>&1); code=$?
  [ "$code" -eq 1 ] && pass "ps1 dirty exits 1" || fail "ps1 dirty exit=$code out=$out"
  case "$out" in *"$token"*) fail "ps1 leaked the secret";; *) pass "ps1 hides the secret";; esac
  pwsh -NoProfile -File scripts/ScanSecrets.ps1 "$(cygpath -w "$clean" 2>/dev/null || echo "$clean")" >/dev/null 2>&1 && pass "ps1 clean exits 0" || fail "ps1 clean flagged"
fi
finish

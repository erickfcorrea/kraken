#!/usr/bin/env bash
# Runs every tests/test-*.sh and exits non-zero if any of them fails.
cd "$(dirname "$0")" || exit 99
status=0
for t in test-*.sh; do
  echo "== $t"
  bash "$t" || status=1
done
[ "$status" -eq 0 ] && echo "ALL TESTS PASSED" || echo "SOME TESTS FAILED"
exit "$status"

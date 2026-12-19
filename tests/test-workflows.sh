#!/usr/bin/env bash
# Promotion PRs must not start a doomed CI run, and promote branches are cleaned up later.
. "$(dirname "$0")/lib.sh"
CI=.github/workflows/ci.yml; AM=.github/workflows/auto-merge.yml
assert_contains "$CI" "!startsWith(github.head_ref, 'promote/')"
grep -q -- '--delete-branch' "$AM" && fail "auto-merge deletes the branch while its CI starts" || pass "no immediate branch delete"
assert_contains "$AM" "refs/heads/promote/"
finish

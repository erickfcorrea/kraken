#!/usr/bin/env bash
# Paperclip's embedded postgres detaches from the onboarding process tree on
# macOS/Linux; setup must stop it too (only the one using this data dir).
. "$(dirname "$0")/lib.sh"
case "${OSTYPE:-}" in msys*|cygwin*) pass "skipped on Windows (taskkill /T covers it)"; finish; exit $?;; esac
. scripts/lib/steps.sh
d=$(mktemp -d); other=$(mktemp -d)
# A supervisor that restarts postgres whenever it dies, like Paperclip's server does.
bash -c "while true; do bash -c \"exec -a 'postgres -D $d/instances/default/db -p 54329' sleep 300\"; sleep 0.2; done" & sup=$!
bash -c "exec -a 'postgres -D $other/instances/default/db -p 5432' sleep 300" & theirs=$!
sleep 1
stop_paperclip_db "$d"; sleep 1
sleep 1
ps -eo args= | grep -q "^postgres -D $d/instances/default/db" && fail "Paperclip postgres was restarted / still running" || pass "Paperclip postgres stopped"
kill -0 "$sup" 2>/dev/null && { fail "the process restarting postgres is still alive"; kill "$sup"; } || pass "restarting parent stopped"
kill -0 "$theirs" 2>/dev/null && pass "other postgres untouched" || fail "stopped a postgres that is not Paperclip's"
kill "$theirs" 2>/dev/null
assert_contains scripts/setup.sh 'stop_paperclip_db "$PC_HOME"'
finish

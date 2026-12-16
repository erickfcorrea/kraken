#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
check_output() { # $1 label, $2 json
  local res
  res=$(printf '%s' "$2" | node -e '
    let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{
      try{const j=JSON.parse(s),h=j.hookSpecificOutput||{},c=h.additionalContext||"";const e=[];
        if(h.hookEventName!=="SessionStart")e.push("event");
        for(const k of ["kraken-video","kraken-operacoes","kraken-dev","kraken-diagramas","kraken-marketing"]) if(!c.includes(k))e.push("missing "+k);
        if(c.split("\n").length>40)e.push("more than 40 lines");
        console.log(e.join(","));}catch(x){console.log("invalid json: "+x.message)}})')
  [ -z "$res" ] && pass "$1" || fail "$1: $res"
}
assert_file plugin/hooks/hooks.json
assert_file plugin/hooks/run-hook.cmd
assert_file plugin/hooks/session-start
assert_file plugin/skills/kraken/BOOT.md
check_output "hook output" "$(CLAUDE_PLUGIN_ROOT=plugin sh plugin/hooks/session-start 2>&1)"
tmp=$(mktemp -d)/"pasta com espaco"
mkdir -p "$tmp" && cp -r plugin "$tmp/"
check_output "hook output from path with spaces" "$(CLAUDE_PLUGIN_ROOT="$tmp/plugin" sh "$tmp/plugin/hooks/session-start" 2>&1)"
# The no-bash behaviour comes from Superpowers' run-hook.cmd, which upstream tests.
# We pin that our copy is identical apart from the attribution lines.
if [ -f plugin/hooks/run-hook.cmd ]; then
  if diff <(grep -v '^REM Kraken:' plugin/hooks/run-hook.cmd | tr -d '\r') <(tr -d '\r' < vendor/superpowers/hooks/run-hook.cmd) >/dev/null; then
    pass "run-hook.cmd matches upstream Superpowers (silent exit without bash)"
  else fail "run-hook.cmd drifted from vendor/superpowers/hooks/run-hook.cmd"; fi
  assert_contains plugin/hooks/run-hook.cmd "REM Kraken: copied from obra/superpowers (MIT)"
fi
eol=$(git check-attr eol -- plugin/hooks/run-hook.cmd plugin/hooks/session-start)
case "$eol" in *crlf*) fail "hook files must be LF in git (polyglot .cmd): $eol";; *) pass "hook files stay LF";; esac
finish

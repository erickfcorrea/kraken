#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
SKILLS="kraken kraken-dev kraken-video kraken-diagramas kraken-design kraken-marketing kraken-operacoes"
fm() { awk -v k="$2" 'NR==1&&$0!="---"{exit} NR>1&&$0=="---"{exit} NR>1{ if (index($0,k": ")==1){sub(k": ","");print;exit} }' "$1"; }
for s in $SKILLS; do
  f="plugin/skills/$s/SKILL.md"
  assert_file "$f"
  [ -f "$f" ] || continue
  [ "$(fm "$f" name)" = "$s" ] && pass "$s name" || fail "$s frontmatter name"
  case "$(fm "$f" description)" in "Use quando"*) pass "$s description";; *) fail "$s description must start with 'Use quando'";; esac
done
for s in kraken-dev kraken-video kraken-diagramas kraken-marketing kraken-operacoes; do
  assert_contains plugin/skills/kraken/SKILL.md "$s"
done
assert_contains plugin/skills/kraken/SKILL.md "perguntas rápidas"
for w in HyperFrames OpenMontage yt-dlp kraken-render custo; do assert_contains plugin/skills/kraken-video/SKILL.md "$w"; done
for w in brainstorming writing-plans test-driven-development systematic-debugging verification-before-completion; do assert_contains plugin/skills/kraken-dev/SKILL.md "$w"; done
for w in "paperclipai@latest onboard" "paperclipai@latest run" "local-cli"; do assert_contains plugin/skills/kraken-operacoes/SKILL.md "$w"; done
assert_contains plugin/skills/kraken-diagramas/SKILL.md "diagram-design"
for w in kraken-video kraken-diagramas; do assert_contains plugin/skills/kraken-marketing/SKILL.md "$w"; done
for a in kraken-render kraken-pesquisa; do
  f="plugin/agents/$a.md"; assert_file "$f"; [ -f "$f" ] || continue
  [ "$(fm "$f" name)" = "$a" ] && pass "$a name" || fail "$a name"
  [ -n "$(fm "$f" description)" ] && pass "$a description" || fail "$a description"
  [ -n "$(fm "$f" tools)" ] && pass "$a tools" || fail "$a tools"
done
# router table and BOOT.md must name the same specialists
r=$(grep -oE 'kraken-(dev|video|diagramas|design|marketing|operacoes)' plugin/skills/kraken/SKILL.md | sort -u | tr '\n' ' ')
b=$(grep -oE 'kraken-(dev|video|diagramas|design|marketing|operacoes)' plugin/skills/kraken/BOOT.md | sort -u | tr '\n' ' ')
[ "$r" = "$b" ] && pass "router and BOOT agree" || fail "router ($r) != BOOT ($b)"
hits=$(grep -rlE 'C:\\\\Users|C:/Users|/Users/[A-Za-z]|/home/[a-z]' plugin/agents plugin/hooks plugin/skills/kraken* || true)  # bundled skills quote example paths
[ -z "$hits" ] && pass "no absolute user paths in plugin/" || fail "absolute user paths in: $hits"
if command -v claude >/dev/null 2>&1; then
  claude plugin validate plugin >/dev/null 2>&1 && pass "validate plugin" || fail "claude plugin validate plugin"
fi
finish

#!/usr/bin/env bash
# The crew: one Director in the conversation, eleven jobs that hand work to each other, every agent in exactly one job.
. "$(dirname "$0")/lib.sh"
MAP=plugin/skills/kraken/TIMES.md; R=plugin/skills/kraken/SKILL.md; B=plugin/skills/kraken/BOOT.md; M=plugin/skills/kraken-marketing/SKILL.md
CREW='1|Espião|competitor-profiling
2|Estrategista|offers
3|Copywriter|copywriting
4|Editor|editor
5|Motion designer|motion
6|Social media|social
7|Designer de carrossel|carrossel
8|Designer de página|frontend-design
9|TI|ti
10|Gestor de tráfego|trafego
11|Comercial|comercial'

# the map lists the twelve jobs, in the order the work moves
while IFS='|' read -r n job lead; do
  f=plugin/agents/kraken-$lead.md
  assert_file "$f"
  assert_contains "$MAP" "| $n | **$job** | \`kraken-$lead\` |"
  assert_contains "$MAP" "## $n. $job"
  assert_contains "$f" "(cargo $n)"
  assert_contains "$f" ".agents/equipe/"
  # a new chat must know who to call by job name, without opening the map
  grep -F "$job" "$B" | grep -qF "$lead" && pass "BOOT: $job → $lead" || fail "BOOT does not link $job to $lead"
done <<< "$CREW"
assert_contains "$MAP" '| 12 | **Diretor** | `kraken:kraken` |'

# every agent belongs to exactly one job
for f in plugin/agents/*.md; do
  a=$(basename "$f" .md); n=$(grep -cE "^\| \`$a\` " "$MAP")
  [ "$n" -eq 1 ] && pass "$a has one job" || fail "$a appears in $n jobs"
done

# the pipeline follows the same order
last=0; order=ok
while IFS='|' read -r _ job lead; do
  l=$(grep -nE "^[0-9]+\. .*\`kraken-$lead\`" "$M" | head -1 | cut -d: -f1)
  { [ -n "$l" ] && [ "$l" -gt "$last" ]; } || { order="$job"; break; }
  last=$l
done <<< "$CREW"
[ "$order" = ok ] && pass "pipeline order" || fail "pipeline breaks at $order"

# the Director delegates, keeps the board and asks before anything goes live
for w in "Diretor" "Esteira completa" ".agents/equipe/quadro.md" "sem o ok do usuário"; do assert_contains "$R" "$w"; done
assert_contains "$B" "Você é o Diretor"
assert_contains "$B" ".agents/equipe/quadro.md"

# jobs that touch money, domains or customers only prepare the work
for a in ti trafego comercial; do assert_contains "plugin/agents/kraken-$a.md" "ok do usuário"; done
for a in trafego comercial; do
  grep -qE '^tools:.*\b(Bash|Write|Edit)\b' "plugin/agents/kraken-$a.md" && fail "$a must only read" || pass "$a only reads"
done
assert_contains plugin/agents/kraken-ti.md "Nunca peça nem escreva senha"
# the count in the public descriptions is the real one
n=$(find plugin/agents -name '*.md' | wc -l | tr -d ' ')
assert_contains plugin/.claude-plugin/plugin.json "$n agents"
finish

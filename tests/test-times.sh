#!/usr/bin/env bash
# Teams: every bundled skill has its agent, every agent is on the map, nobody can publish or install on their own.
. "$(dirname "$0")/lib.sh"
MAP=plugin/skills/kraken/TIMES.md; REG=plugin/skills/kraken/EMBUTIDAS.md
assert_file "$MAP"; assert_file "$REG"
fm() { awk -v k="$2" 'NR==1&&$0!="---"{exit} NR>1&&$0=="---"{exit} NR>1{ if (index($0,k": ")==1){sub(k": ","");print;exit} }' "$1"; }
while IFS='|' read -r _ s _; do
  s=$(printf '%s' "$s" | tr -d ' `')
  assert_file "plugin/skills/$s/SKILL.md"; assert_file "plugin/skills/$s/LICENSE"
  [ "$(fm "plugin/skills/$s/SKILL.md" name)" = "$s" ] && pass "$s name" || fail "$s frontmatter name"
  [ "$(fm "plugin/skills/$s/SKILL.md" disable-model-invocation)" = true ] && pass "$s stays out of the context" || fail "$s loads its description in every session"
  grep -q "skills/$s/SKILL.md" plugin/agents/*.md && pass "$s has an agent" || fail "$s has no agent"
done < <(grep -E '^\| `' "$REG")
for f in plugin/agents/*.md; do
  n=$(basename "$f" .md)
  [ "$(fm "$f" name)" = "$n" ] && pass "$n name" || fail "$n frontmatter name"
  assert_contains "$MAP" "\`$n\`"
  d=$(fm "$f" description); [ -n "$d" ] && [ "${#d}" -le 260 ] && pass "$n description (${#d})" || fail "$n description missing or too long (${#d})"
  while read -r p; do [ -e "plugin/$p" ] && pass "$n → $p" || fail "$n points to missing $p"; done < <(grep -oE '\$\{CLAUDE_PLUGIN_ROOT\}/[A-Za-z0-9_./-]+[A-Za-z0-9]' "$f" | sed 's/.*ROOT}\///' | sort -u)
done
while read -r a; do assert_file "plugin/agents/$a.md"; done < <(grep -oE '^\| `kraken-[a-z0-9-]+`' "$MAP" | tr -d '|` ' | sort -u)
for a in po pm tech-lead; do assert_contains plugin/skills/kraken/SKILL.md "kraken-$a"; assert_contains plugin/skills/kraken/BOOT.md "kraken-$a"; done
assert_contains plugin/skills/kraken/SKILL.md "Quem decide vem antes de quem produz"
assert_contains plugin/agents/kraken-agent-reach.md "só conteúdo público"
assert_contains plugin/agents/kraken-last30days.md "Nunca leia cookie"
for s in $(grep -oE 'https://github.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+' <(sed -E 's/^\| `[^|]*\| ([^ |]+).*/https:\/\/github.com\/\1/' "$REG" | grep '^https') | sort -u); do assert_contains THIRD_PARTY_NOTICES.md "$s"; done
n=$(bash scripts/skills-embutidas.sh --dry-run | wc -l); [ "$n" -ge 27 ] && pass "$n bundled skills listed" || fail "only $n bundled skills listed"
finish

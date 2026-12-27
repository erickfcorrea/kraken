#!/usr/bin/env bash
# Design specialist: five front-end design projects wired into Kraken.
. "$(dirname "$0")/lib.sh"
declare -A REPOS=(
  [taste-skill]=https://github.com/Leonxlnx/taste-skill
  [ui-ux-pro-max]=https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
  [awesome-claude-design]=https://github.com/VoltAgent/awesome-claude-design
  [design-motion-principles]=https://github.com/kylezantos/design-motion-principles
  [design-md-chrome]=https://github.com/bergside/design-md-chrome
)
for n in "${!REPOS[@]}"; do
  assert_dir "vendor/$n"; assert_contains .gitmodules "${REPOS[$n]}"
  assert_contains THIRD_PARTY_NOTICES.md "${REPOS[$n]}"
  assert_contains scripts/doctor.sh "$n"; assert_contains scripts/doctor.ps1 "$n"
done
D=plugin/skills/kraken-design/SKILL.md
assert_file "$D"
grep -q '^name: kraken-design$' "$D" && pass "design name" || fail "design name"
grep -q '^description: Use quando' "$D" && pass "design description" || fail "design description"
for w in design-taste-frontend ui-ux-pro-max design-motion-principles awesome-claude-design design-md-chrome DESIGN.md kraken-qa-visual; do assert_contains "$D" "$w"; done
for w in "Portão" "style.mjs" "search.py" "--design-system" "look.mjs" "8 seções" "não substitua pelo seu gosto" "Padrão de impacto" "Three.js" "ScrollTrigger" "--motion 9"; do assert_contains "$D" "$w"; done
for f in vendor/taste-skill/skills/taste-skill/scripts/style.mjs vendor/taste-skill/skills/taste-skill/scripts/look.mjs vendor/ui-ux-pro-max/.claude/skills/ui-ux-pro-max/scripts/search.py; do assert_file "$f"; done
for f in plugin/skills/kraken/SKILL.md plugin/skills/kraken/BOOT.md plugin/skills/kraken/CATALOGO.md plugin/skills/kraken-dev/SKILL.md GUIA-MESTRE.md; do assert_contains "$f" "kraken-design"; done
CAT=plugin/skills/kraken/CATALOGO.md
assert_contains "$CAT" "taste-skill:design-taste-frontend"
assert_contains "$CAT" "ui-ux-pro-max:ui-ux-pro-max"
while read -r ref; do
  tool=${ref%%:*}; name=${ref#*:}
  case "$tool" in
    taste-skill) grep -rqlx "name: $name" --include=SKILL.md vendor/taste-skill/skills;;
    ui-ux-pro-max) grep -rqlx "name: $name" --include=SKILL.md vendor/ui-ux-pro-max/.claude/skills;;
  esac && pass "exists: $ref" || fail "unknown $ref"
done < <(grep -oE '\b(taste-skill|ui-ux-pro-max):[a-z0-9-]+' "$CAT" | sort -u)
for s in scripts/setup.sh scripts/setup.ps1; do
  assert_contains "$s" "vendor/taste-skill"; assert_contains "$s" "vendor/ui-ux-pro-max"
done
# video specialist must enforce HyperFrames' own quality steps
V=plugin/skills/kraken-video/SKILL.md
for w in "story.md" "motion.md" "review.md" "Qualidade"; do assert_contains "$V" "$w"; done
finish

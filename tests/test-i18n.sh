#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
LANGS="pt-BR es zh-CN ja fr de"
FILES="README.md"; for l in $LANGS; do FILES="$FILES docs/i18n/README.$l.md"; done
for f in $FILES; do assert_file "$f"; done
en_h2=$( [ -f README.md ] && grep -c '^## ' README.md || echo 0)
[ "$en_h2" -eq 9 ] && pass "English has 9 sections" || fail "English has $en_h2 sections (want 9)"
for f in $FILES; do
  [ -f "$f" ] || continue
  n=$(grep -c '^## ' "$f"); [ "$n" -eq "$en_h2" ] && pass "$f has $n sections" || fail "$f has $n sections, English has $en_h2"
  for w in "English" "Português (Brasil)" "Español" "简体中文" "日本語" "Français" "Deutsch"; do assert_contains "$f" "$w"; done
  assert_contains "$f" "git clone --recurse-submodules https://github.com/erickfcorrea/kraken"
  grep -qE '^<p[^>]*>.*(\]\(|\*\*)' "$f" && fail "$f has markdown inside an HTML block (GitHub won't render it)" || pass "$f HTML blocks are pure HTML"
  # every relative link / image must resolve
  dir=$(dirname "$f")
  for link in $(grep -oE '\]\(([^)#]+)|src="[^"]+"|srcset="[^"]+"|href="[^"]+"' "$f" | sed -E 's/^\]\(//; s/^(src|srcset|href)="//; s/"$//' | grep -vE '^(https?:|mailto:)'); do
    [ -e "$dir/$link" ] && pass "$f → $link" || fail "$f broken link $link"; done
done
for l in $LANGS; do assert_contains "docs/i18n/README.$l.md" "README.md"; done
finish

#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
FILES="assets/kraken-banner-light.svg assets/kraken-banner-dark.svg assets/kraken-logo.svg assets/architecture.svg assets/architecture.png
assets/icons/dev.svg assets/icons/video.svg assets/icons/diagram.svg assets/icons/marketing.svg assets/icons/ops.svg"
for f in $FILES; do
  assert_file "$f"; [ -f "$f" ] || continue
  size=$(wc -c < "$f"); [ "$size" -lt 512000 ] && pass "$f < 500 KB" || fail "$f is $size bytes"
  case "$f" in *.svg)
    head -c 400 "$f" | grep -q '<svg' && pass "$f is svg" || fail "$f has no <svg root"
    grep -qE '<image[^>]+href="https?:' "$f" && fail "$f hotlinks remote images" || pass "$f self-contained"
    node -e 'const s=require("fs").readFileSync(process.argv[1],"utf8");const o=(s.match(/<[a-zA-Z][^>]*[^/]>/g)||[]).length,c=(s.match(/<\/[a-zA-Z]/g)||[]).length;process.exit(Math.abs(o-c)<=1&&s.trim().endsWith("</svg>")?0:1)' "$f" \
      && pass "$f tags balanced" || fail "$f looks malformed";;
  esac
done
[ -f assets/architecture.png ] && head -c 8 assets/architecture.png | od -An -tx1 | grep -q "89 50 4e 47" && pass "png signature" || fail "architecture.png not a PNG"
assert_file assets/kraken-demo.gif
assert_contains README.md "assets/kraken-demo.gif"
assert_file docs/demo-video/index.html
finish

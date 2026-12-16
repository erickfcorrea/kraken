#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
T=THIRD_PARTY_NOTICES.md
for f in $T SECURITY.md CONTRIBUTING.md CODE_OF_CONDUCT.md; do assert_file "$f"; done
for u in https://github.com/obra/superpowers https://github.com/heygen-com/hyperframes https://github.com/OpenMontageInc/OpenMontage \
         https://github.com/paperclipai/paperclip https://github.com/cathrynlavery/diagram-design https://github.com/yt-dlp/yt-dlp; do
  assert_contains $T "$u"; done
for w in "MIT" "Apache-2.0" "AGPL-3.0" "Unlicense" "not affiliated" "git submodule" "Anthropic" "NOTICE" "network"; do assert_contains $T "$w"; done
# copyright lines copied verbatim from each upstream LICENSE that has one
for s in superpowers paperclip diagram-design; do
  line=$(grep -m1 '^Copyright' "vendor/$s/LICENSE"); assert_contains $T "$line"; done
line=$(grep -m1 'Copyright 20' vendor/hyperframes/LICENSE | sed 's/^ *//'); assert_contains $T "$line"
assert_contains SECURITY.md "Private vulnerability reporting"
assert_contains SECURITY.md ".env"
assert_contains CONTRIBUTING.md "homo"
assert_contains CONTRIBUTING.md "bash tests/run-all.sh"
assert_contains CODE_OF_CONDUCT.md "Contributor Covenant"
assert_not_contains CODE_OF_CONDUCT.md "@gmail.com"
finish

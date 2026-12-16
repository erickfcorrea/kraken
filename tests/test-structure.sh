#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
declare -A REPOS=(
  [superpowers]=https://github.com/obra/superpowers
  [hyperframes]=https://github.com/heygen-com/hyperframes
  [openmontage]=https://github.com/OpenMontageInc/OpenMontage
  [paperclip]=https://github.com/paperclipai/paperclip
  [diagram-design]=https://github.com/cathrynlavery/diagram-design
  [yt-dlp]=https://github.com/yt-dlp/yt-dlp
)
for name in "${!REPOS[@]}"; do
  assert_dir "vendor/$name"
  assert_contains .gitmodules "${REPOS[$name]}"
done
assert_contains LICENSE "MIT License"
for p in .env '*.pem' '*.key' 'credentials*.json' node_modules/ .venv/; do
  assert_contains .gitignore "$p"
done
assert_file .env.example
if [ -f .env.example ]; then
  bad=$(grep -vE '^\s*(#.*)?$' .env.example | grep -vE '^[A-Z0-9_]+=$' || true)
  [ -z "$bad" ] && pass ".env.example has names only" || fail ".env.example has values: $bad"
fi
finish

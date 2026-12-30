#!/usr/bin/env bash
# Problems found installing Kraken on a real Kali (rolling, Python 3.14, Node 24, npm 12), plus the updater.
. "$(dirname "$0")/lib.sh"
FAKE="$ROOT/tests/fixtures/fake-claude"
has() { case "$2" in *"$3"*) pass "$1";; *) fail "$1: missing '$3'";; esac; }
hasnt() { case "$2" in *"$3"*) fail "$1: unexpected '$3'";; *) pass "$1";; esac; }
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT

# 1. a venv that failed halfway (no python3-venv) is not kept, and one left by an older setup is rebuilt
cat > "$T/py-ok" <<'P'
#!/bin/sh
# python stand-in: "-m venv DIR" makes a venv whose pip works
[ "$1 $2" = "-m venv" ] && { mkdir -p "$3/bin"; printf '#!/bin/sh\nexit 0\n' > "$3/bin/python"; chmod +x "$3/bin/python"; exit 0; }
exit 0
P
cat > "$T/py-novenv" <<'P'
#!/bin/sh
[ "$1 $2" = "-m venv" ] && { mkdir -p "$3/bin"; exit 1; }
exit 1
P
chmod +x "$T/py-ok" "$T/py-novenv"
venv() { ( DRY_RUN=0; . scripts/lib/steps.sh; KRAKEN_LOG=/dev/null; make_venv "venv" "$1" "$2" ); }
venv "$T/py-novenv" "$T/v1" >/dev/null && fail "failed venv reported as ok" || pass "failed venv is a failure"
[ -e "$T/v1" ] && fail "half-made venv left behind" || pass "half-made venv removed"
mkdir -p "$T/v2/bin"; printf '#!/bin/sh\nexit 1\n' > "$T/v2/bin/python"; chmod +x "$T/v2/bin/python"
out=$(venv "$T/py-ok" "$T/v2"); has "broken venv is rebuilt" "$out" "✓ venv"
"$T/v2/bin/python" -m pip --version && pass "rebuilt venv works" || fail "rebuilt venv is still broken"
touch "$T/v2/keep"; venv "$T/py-ok" "$T/v2" >/dev/null; [ -e "$T/v2/keep" ] && pass "a working venv is left alone" || fail "a working venv was rebuilt"

# 2. a claude command that does not open is one clear problem, not one per plugin
printf '#!/bin/sh\necho "Error: claude native binary not installed." >&2\nexit 1\n' > "$T/claude-broken"; chmod +x "$T/claude-broken"
out=$(KRAKEN_CLAUDE_BIN="$T/claude-broken" bash scripts/setup.sh --dry-run --sem-pesados 2>&1)
has "setup explains a broken claude" "$out" "claude CLI instalado, mas não abre"; hasnt "setup does not try plugins" "$out" "marketplace add"
out=$(KRAKEN_SKIP_HEAVY=1 KRAKEN_CLAUDE_BIN="$T/claude-broken" bash scripts/doctor.sh 2>&1)
has "doctor explains a broken claude" "$out" "claude CLI instalado, mas não abre"; hasnt "doctor does not list plugins" "$out" "✗ plugin"

# 3. npm is a package of its own on Kali and Debian; the missing ones come in one command
out=$(KRAKEN_FAKE_MISSING="npm ffmpeg" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run --sem-pesados 2>&1)
has "missing npm reported" "$out" "✗ npm"
( . scripts/lib/steps.sh; APT_MISSING=""; need_apt npm; need_apt ffmpeg; need_apt npm; [ "$APT_MISSING" = "npm ffmpeg" ] ) && pass "package list without repeats" || fail "package list"
if command -v apt-get >/dev/null 2>&1; then
  has "one apt command for everything" "$out" "sudo apt install -y"
  out=$(KRAKEN_FAKE_MISSING=unzip KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run --sem-pesados 2>&1); has "unzip reported (Chrome download)" "$out" "✗ unzip"
fi

# 4. sudo would install everything for root instead of the user
if [ "$(id -u)" = 0 ]; then
  out=$(SUDO_USER=alguem KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1); code=$?
  has "sudo is refused" "$out" "sem sudo"; [ "$code" = 64 ] && pass "sudo exit code" || fail "sudo exit code $code"
fi

# 5. Paperclip: npm 12 skips the script that links its Postgres libraries
P="$T/npm/_npx/abc/node_modules/@embedded-postgres/linux-x64"; mkdir -p "$P/scripts" "$P/native"
printf 'require("fs").writeFileSync("native/linked","1")\n' > "$P/scripts/hydrate-symlinks.js"
( DRY_RUN=0; . scripts/lib/steps.sh; KRAKEN_LOG=/dev/null; link_paperclip_db "$T/npm" )
[ -f "$P/native/linked" ] && pass "Postgres libraries linked" || fail "Postgres libraries not linked"
pc="$T/pc"; mkdir -p "$pc/instances/default/db"; echo '{ "database": { "mode": "embedded-postgres" } }' > "$pc/instances/default/config.json"
ready() { ( . scripts/lib/steps.sh; paperclip_ready "$pc" ); }
ready && fail "config without a database counts as ready" || pass "config without a database is not ready"
out=$(KRAKEN_PAPERCLIP_HOME="$pc" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/doctor.sh 2>&1); has "doctor sees the missing database" "$out" "✗ Paperclip"
out=$(KRAKEN_PAPERCLIP_HOME="$pc" KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/setup.sh --dry-run 2>&1); hasnt "setup tries again" "$out" "Paperclip já configurado"
echo 18 > "$pc/instances/default/db/PG_VERSION"; ready && pass "config with a database is ready" || fail "healthy Paperclip not recognised"

# 6. the updater brings Kraken itself, and says so when it cannot
g() { git -c user.name=t -c user.email=t@example.invalid -c init.defaultBranch=main "$@"; }
g init -q --bare "$T/up.git"; g clone -q "$T/up.git" "$T/dev" 2>/dev/null
(cd "$T/dev" && git checkout -q -B main && mkdir -p scripts/lib && cp "$ROOT"/scripts/update.sh "$ROOT"/scripts/update.ps1 scripts/ && cp "$ROOT"/scripts/lib/steps.sh "$ROOT"/scripts/lib/Steps.psm1 scripts/lib/ && echo '* -text' > .gitattributes && echo v1 > V && git add -A && g commit -qm v1 && git push -q -u origin main) 2>/dev/null
publish() { (cd "$T/dev" && echo "$1" > V && g commit -qam "$1" && git push -q origin main) 2>/dev/null; }
g clone -q -b main "$T/up.git" "$T/user"; publish v2
up() { (cd "$T/user" && KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/update.sh 2>&1); }
out=$(up); [ "$(cat "$T/user/V")" = v2 ] && pass "update brings Kraken itself" || fail "update left Kraken at $(cat "$T/user/V")"
# someone who ran the updater before has vendor/ ahead of what Kraken records: the pull must still work
sub() { (cd "$T/lib" && echo "$1" > L && g add L && g commit -qm "$1"); }
g init -q "$T/lib"; sub l1; export GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=protocol.file.allow GIT_CONFIG_VALUE_0=always
(cd "$T/dev" && git submodule --quiet add "$T/lib" vendor/lib && g commit -qm sub && git push -q origin main) 2>/dev/null
g clone -q --recurse-submodules -b main "$T/up.git" "$T/ahead" 2>/dev/null; sub l2
(cd "$T/ahead" && KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/update.sh >/dev/null 2>&1); [ "$(cat "$T/ahead/vendor/lib/L")" = l2 ] && pass "vendor moved ahead" || fail "vendor not updated"
(cd "$T/dev/vendor/lib" && git pull -q origin HEAD 2>/dev/null; cd "$T/dev" && g commit -qam "bump" && git push -q origin main) 2>/dev/null; sub l3; publish v2b
out=$(cd "$T/ahead" && KRAKEN_CLAUDE_BIN="$FAKE" bash scripts/update.sh 2>&1)
[ "$(cat "$T/ahead/V")" = v2b ] && [ "$(cat "$T/ahead/vendor/lib/L")" = l3 ] && pass "update works with vendor/ ahead" || fail "vendor/ ahead blocks the update: $out"
(cd "$T/user" && echo meu > nota && git add nota && g commit -qm local); publish v3
out=$(up); code=$?; has "diverged copy is reported" "$out" "✗ Kraken"; [ "$code" -ge 1 ] && pass "diverged update fails" || fail "diverged update looks fine"
[ -f "$T/user/nota" ] && pass "local commit kept" || fail "local commit lost"
if command -v pwsh >/dev/null 2>&1; then
  g clone -q -b main "$T/up.git" "$T/user-ps"; publish v4
  (cd "$T/user-ps" && KRAKEN_CLAUDE_BIN="$FAKE" pwsh -NoProfile -File scripts/update.ps1 >/dev/null 2>&1)
  [ "$(cat "$T/user-ps/V")" = v4 ] && pass "ps1 update brings Kraken itself" || fail "ps1 update left Kraken at $(cat "$T/user-ps/V")"
fi

# 7. docs and CI know Kali
assert_contains NOVO-COMPUTADOR.md "Kali"
assert_contains .github/workflows/install-linux.yml "kalilinux/kali-rolling"
assert_contains plugin/agents/kraken-editor.md "whisper.cpp"
grep -nE '(^|[|&;( ])python -c' tests/*.sh | grep -v 'test-linux.sh' && fail "tests call python, which Kali does not have" || pass "tests do not need a python command"
finish

#!/usr/bin/env bash
# Shared helpers for Kraken's POSIX scripts (setup, doctor, update).
# Every step prints ✓/✗ and the run continues; KRAKEN_FAILS counts the ✗.
KRAKEN_FAILS=0
KRAKEN_FAILED_LIST=""
DRY_RUN=${DRY_RUN:-0}
CLAUDE_BIN=${KRAKEN_CLAUDE_BIN:-claude}

step() { printf '\n== [%s/%s] %s\n' "$1" "$2" "$3"; }
ok()   { printf '  ✓ %s\n' "$1"; }
ko()   { # message, optional hint
  printf '  ✗ %s\n' "$1"
  [ -n "${2:-}" ] && printf '    → %s\n' "$2"
  KRAKEN_FAILS=$((KRAKEN_FAILS + 1))
  KRAKEN_FAILED_LIST="${KRAKEN_FAILED_LIST}  - $1\n"
}
info() { printf '  · %s\n' "$1"; }

# run "<description>" cmd args... : executes (or prints in dry-run); ✓/✗ by exit code.
run() {
  desc=$1; shift
  if [ "$DRY_RUN" = 1 ]; then printf '  [dry-run] %s\n' "$*"; return 0; fi
  if "$@" >>"${KRAKEN_LOG:-/dev/null}" 2>&1; then ok "$desc"; return 0; fi
  ko "$desc" "veja o log: ${KRAKEN_LOG:-(sem log)}"; return 1
}

# try_optional "<description>" cmd args... : like run, but a failure is only a note.
try_optional() {
  desc=$1; shift
  if [ "$DRY_RUN" = 1 ]; then printf '  [dry-run] %s\n' "$*"; return 0; fi
  if "$@" >>"${KRAKEN_LOG:-/dev/null}" 2>&1; then ok "$desc"; else info "$desc: não instalado (opcional)"; fi
  return 0
}

# persist_kraken_home <path>: export KRAKEN_HOME in ~/.bashrc, ~/.zshrc and
# ~/.profile (login shells, macOS zsh), replacing any older line. No sed, so
# any character in the path is kept as is.
persist_kraken_home() {
  for rc in "$HOME/.bashrc" "$HOME/.zshrc" "$HOME/.profile"; do
    touch "$rc" || continue
    tmp_rc="$rc.kraken-tmp"
    grep -v '^export KRAKEN_HOME=' "$rc" > "$tmp_rc" || true
    printf 'export KRAKEN_HOME="%s"\n' "$1" >> "$tmp_rc"
    cat "$tmp_rc" > "$rc" && rm -f "$tmp_rc"
  done
}

# stop_paperclip_db <paperclip-home>: Paperclip's embedded postgres detaches from
# the onboarding process tree on macOS/Linux, so stop_tree misses it. Stop only
# the postgres serving this Paperclip data dir (Windows: taskkill /T covers it).
stop_paperclip_db() {
  pat="-D $1/instances/default/db"
  i=0
  # Only processes whose program is postgres and that serve this data dir.
  while pids=$(ps -eo pid=,args= 2>/dev/null | awk -v pat="$pat" '{ n = split($2, p, "/"); if (p[n] == "postgres" && index($0, pat)) print $1 }') && [ -n "$pids" ]; do
    echo "stop_paperclip_db: try $i, pids: $pids" >>"${KRAKEN_LOG:-/dev/null}"
    if [ "$i" -lt 5 ]; then sig=TERM; else sig=KILL; fi
    # Stop whatever restarts postgres first (Paperclip's server), then postgres.
    for pid in $pids; do
      ppid=$(ps -o ppid= -p "$pid" 2>/dev/null | tr -d ' ')
      if [ -n "$ppid" ] && [ "$ppid" -gt 1 ]; then
        echo "stop_paperclip_db: parent $ppid: $(ps -o args= -p "$ppid" 2>/dev/null | cut -c1-120)" >>"${KRAKEN_LOG:-/dev/null}"
        kill -s "$sig" "$ppid" 2>/dev/null
      fi
    done
    # shellcheck disable=SC2086
    kill -s "$sig" $pids 2>/dev/null
    i=$((i+1)); [ "$i" -ge 10 ] && break
    sleep 1
  done
  echo "stop_paperclip_db: done after $i tries (pattern: $pat)" >>"${KRAKEN_LOG:-/dev/null}"
  return 0
}

# have <tool>: on PATH and not listed in KRAKEN_FAKE_MISSING (comma/space list, for tests).
have() {
  _fake=$1; [ "$_fake" = python3 ] && _fake=python
  case ",${KRAKEN_FAKE_MISSING:-}," in *",$_fake,"*) return 1;; esac
  case " ${KRAKEN_FAKE_MISSING:-} " in *" $_fake "*) return 1;; esac
  command -v "$1" >/dev/null 2>&1
}

# version_ge <have> <need> : dotted numeric comparison.
version_ge() {
  [ "$(printf '%s\n%s\n' "$2" "$1" | sort -t. -k1,1n -k2,2n -k3,3n | head -1)" = "$2" ]
}

# Python launcher: python3, else python (skipping the Windows Store alias).
python_bin() {
  for p in python3 python; do
    if have "$p" && "$p" -c 'import sys' >/dev/null 2>&1; then echo "$p"; return 0; fi
  done
  return 1
}

# need_apt <package>: remembers a missing package, so the setup can print one command.
APT_MISSING=""
need_apt() { case " $APT_MISSING " in *" $1 "*) ;; *) APT_MISSING="${APT_MISSING:+$APT_MISSING }$1" ;; esac; }

# is_linux / chrome_libs: HyperFrames downloads its own Chrome, which still needs these from the system.
is_linux() { [ "$(uname -s)" = Linux ]; }
chrome_libs() {
  libs=$( { /sbin/ldconfig -p || ldconfig -p; } 2>/dev/null) || return 0
  [ -n "$libs" ] || return 0
  for l in libnss3 libnspr4 libgbm libasound; do case "$libs" in *"$l.so"*) ;; *) return 1 ;; esac; done
}

# make_venv "<description>" <python> <dir>: a venv is good only if its pip runs. One left halfway
# (python3-venv missing) or orphaned by a system Python upgrade (rolling distros) is rebuilt.
make_venv() {
  if [ -d "$3" ]; then
    [ "$DRY_RUN" = 1 ] && return 0
    vp="$3/bin/python"; [ -f "$3/Scripts/python.exe" ] && vp="$3/Scripts/python.exe"
    "$vp" -m pip --version >/dev/null 2>&1 && return 0
    info "$1: a cópia anterior não funciona, criando de novo"
    rm -rf "$3"
  fi
  run "$1" "$2" -m venv "$3" && return 0
  rm -rf "$3"; return 1
}

# claude_ok: the command exists and opens (npm 12 can leave it without its binary). Says why when not.
claude_ok() {
  if ! have "$CLAUDE_BIN" && [ ! -x "$CLAUDE_BIN" ]; then
    ko "claude CLI não encontrado" "instale o Claude Code: https://claude.com/claude-code"; return 1
  fi
  "$CLAUDE_BIN" --version >/dev/null 2>&1 && return 0
  # shellcheck disable=SC2016 # the command is for the user to copy
  ko "claude CLI instalado, mas não abre" 'instalou por npm? rode: node "$(npm root -g)/@anthropic-ai/claude-code/install.cjs" · ou reinstale: https://claude.com/claude-code'
  return 1
}

# link_paperclip_db [npm-cache]: npm 12 (Kali) skips install scripts, and the one from the
# embedded Postgres links its libraries; without it the database exits with code 127.
# Runs only that script, in every copy npx has.
link_paperclip_db() {
  for d in "${1:-$(npm config get cache 2>/dev/null)}"/_npx/*/node_modules/@embedded-postgres/*/; do
    [ -f "$d/scripts/hydrate-symlinks.js" ] || continue
    (cd "$d" && node scripts/hydrate-symlinks.js) >>"${KRAKEN_LOG:-/dev/null}" 2>&1
  done
  return 0
}

# paperclip_ready <paperclip-home>: configured and, when it uses its own database, with one created.
paperclip_ready() {
  c="$1/instances/default"
  [ -f "$c/config.json" ] || return 1
  grep -q '"mode": *"embedded-postgres"' "$c/config.json" || return 0
  [ -f "$c/db/PG_VERSION" ]
}

claude_json() { "$CLAUDE_BIN" "$@" 2>/dev/null || echo '[]'; }
# json_has_name <json> <field> <value-or-prefix@> : crude matcher without jq.
json_has() { printf '%s' "$1" | grep -q "\"$2\": *\"$3"; }

# stop_tree <pid>: stops a background process and its children (Windows-aware).
stop_tree() {
  wp=""; [ -r "/proc/$1/winpid" ] && wp=$(cat "/proc/$1/winpid")
  if [ -n "$wp" ] && command -v taskkill >/dev/null 2>&1; then taskkill //PID "$wp" //T //F >/dev/null 2>&1
  else pkill -TERM -P "$1" 2>/dev/null; kill "$1" 2>/dev/null; fi
  wait "$1" 2>/dev/null || true
}

summary() {
  printf '\n== Resumo\n'
  if [ "$KRAKEN_FAILS" -eq 0 ]; then echo "  ✓ Tudo certo."
  else printf '  ✗ %s etapa(s) com problema:\n' "$KRAKEN_FAILS"; printf '%b' "$KRAKEN_FAILED_LIST"; fi
}

#!/usr/bin/env bash
# Kraken setup for macOS, Linux and Git Bash on Windows.
# Usage: scripts/setup.sh [--dry-run] [--sem-pesados]
# Exit code = number of steps that failed (0 = success).
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY_RUN=0; LIGHT=0
for a in "$@"; do
  case "$a" in
    --dry-run) DRY_RUN=1 ;;
    --sem-pesados) LIGHT=1 ;;
    -h|--help) sed -n 2,4p "$0"; exit 0 ;;
    *) echo "opção desconhecida: $a"; exit 64 ;;
  esac
done
if [ "$(id -u)" = 0 ] && [ -n "${SUDO_USER:-}" ] && [ "$SUDO_USER" != root ]; then
  echo "Rode sem sudo: bash scripts/setup.sh"
  echo "Com sudo, os plugins e a configuração iriam para o root, e não para $SUDO_USER."
  exit 64
fi
. "$ROOT/scripts/lib/steps.sh"
cd "$ROOT" || exit 99
KRAKEN_LOG="${TMPDIR:-/tmp}/kraken-setup.log"; : > "$KRAKEN_LOG" 2>/dev/null || KRAKEN_LOG=/dev/null
N=8
echo "Kraken setup — pasta: $ROOT"
[ "$DRY_RUN" = 1 ] && echo "(modo dry-run: nada será executado)"

# 1. Prerequisites -----------------------------------------------------------
step 1 $N "Pré-requisitos"
if have git; then ok "git"; else ko "git" "instale: https://git-scm.com/downloads"; need_apt git; fi
if have node; then
  v=$(node -v 2>/dev/null | tr -d v)
  if version_ge "$v" 24.11.0; then ok "node $v"; else ko "node $v (precisa ≥ 24.11)" "atualize: https://nodejs.org/"; fi
else
  ko "node" "instale Node ≥ 24.11: https://nodejs.org/"
  # Only Kali's own repository has a recent enough Node.
  grep -qs '^ID=kali' /etc/os-release && need_apt nodejs
fi
if have npm && have npx; then ok "npm"; else ko "npm" "vem com o Node de https://nodejs.org/; no Kali e no Debian é um pacote separado"; have node && need_apt npm; fi
PY=$(python_bin || true)
if [ -n "$PY" ]; then
  v=$("$PY" -c 'import sys;print("%d.%d.%d"%sys.version_info[:3])')
  if version_ge "$v" 3.10.0; then ok "python $v"; else ko "python $v (precisa ≥ 3.10)" "https://www.python.org/downloads/"; PY=""; fi
  if [ -n "$PY" ] && ! "$PY" -c 'import ensurepip' >/dev/null 2>&1; then ko "python3-venv" "sem ele não dá para instalar yt-dlp e OpenMontage"; need_apt python3-venv; PY=""; fi
else ko "python" "instale Python ≥ 3.10: https://www.python.org/downloads/"; need_apt python3; need_apt python3-venv; fi
if have ffmpeg; then ok "ffmpeg"; else ko "ffmpeg" "Windows: winget install Gyan.FFmpeg · macOS: brew install ffmpeg · Linux: sudo apt install ffmpeg"; need_apt ffmpeg; fi
if is_linux; then
  if have unzip; then ok "unzip"; else ko "unzip" "o HyperFrames usa para baixar o Chrome dele"; need_apt unzip; fi
  if chrome_libs; then ok "bibliotecas do Chrome"; else ko "bibliotecas do Chrome" "sem elas o HyperFrames não gera vídeo; o pacote chromium traz todas"; need_apt chromium; fi
fi
if [ -n "$APT_MISSING" ] && have apt-get; then info "instale o que falta e rode o setup de novo: sudo apt install -y $APT_MISSING"; fi
if have pnpm; then ok "pnpm"; else info "pnpm ausente (opcional; para instalar: npm install -g pnpm)"; fi
if [ "$DRY_RUN" = 1 ]; then printf '  [dry-run] definir KRAKEN_HOME=%s\n' "$ROOT"
else
  persist_kraken_home "$ROOT"
  export KRAKEN_HOME="$ROOT"; ok "KRAKEN_HOME=$ROOT (~/.bashrc, ~/.zshrc, ~/.profile)"
fi

# 2. Submodules --------------------------------------------------------------
step 2 $N "Submodules"
run "6 projetos em vendor/" git submodule update --init --recursive

# 3. Claude Code plugins -----------------------------------------------------
step 3 $N "Plugins do Claude Code"
if claude_ok; then
  MKTS=$(claude_json plugin marketplace list --json)
  PLUGS=$(claude_json plugin list --json)
  # plugin | marketplace | marketplace source
  while IFS='|' read -r plugin mkt src; do
    if json_has "$PLUGS" id "$plugin@"; then
      cur=$(printf '%s' "$PLUGS" | grep -oE "\"id\" *: *\"$plugin@[^\"]*\"" | head -1 | sed -E 's/.*"([^"]*)"$/\1/')
      ok "$plugin já instalado (${cur:-$plugin})"
      if [ -n "$cur" ] && [ "$cur" != "$plugin@$mkt" ]; then
        info "para usar a versão que vem com o Kraken: claude plugin uninstall $cur e rode o setup de novo"
      fi
      continue
    fi
    if ! json_has "$MKTS" name "$mkt\""; then
      run "marketplace $mkt" "$CLAUDE_BIN" plugin marketplace add "$src" || continue
    fi
    run "plugin $plugin" "$CLAUDE_BIN" plugin install "$plugin@$mkt"
  done <<LIST
superpowers|superpowers-dev|$ROOT/vendor/superpowers
hyperframes|hyperframes|heygen-com/hyperframes
diagram-design|diagram-design|cathrynlavery/diagram-design
taste-skill|taste-skill|$ROOT/vendor/taste-skill
ui-ux-pro-max|ui-ux-pro-max-skill|$ROOT/vendor/ui-ux-pro-max
kraken|kraken|$ROOT
LIST
fi

# 4. yt-dlp ------------------------------------------------------------------
step 4 $N "yt-dlp"
if [ -n "$PY" ] || [ "$DRY_RUN" = 1 ]; then
  # Kraken's own venv: works on PEP 668 ("externally managed") Pythons too.
  TOOLS="$ROOT/.tools-venv"
  if make_venv "ambiente de ferramentas (.tools-venv)" "${PY:-python}" "$TOOLS"; then
    TPY="$TOOLS/bin/python"; [ -f "$TOOLS/Scripts/python.exe" ] && TPY="$TOOLS/Scripts/python.exe"
    run "yt-dlp instalado" "$TPY" -m pip install -U yt-dlp && \
    run "yt-dlp responde" "$TPY" -m yt_dlp --version
  fi
else ko "yt-dlp (falta Python ou python3-venv)"; fi

# 5. OpenMontage -------------------------------------------------------------
OM="$ROOT/vendor/openmontage"
if [ "$LIGHT" = 1 ]; then step 5 $N "OpenMontage (pulado: --sem-pesados)"
else
  step 5 $N "OpenMontage"
  if [ -n "$PY" ] || [ "$DRY_RUN" = 1 ]; then
    if make_venv "venv" "${PY:-python}" "$OM/.venv"; then
      VPY="$OM/.venv/bin/python"; [ -f "$OM/.venv/Scripts/python.exe" ] && VPY="$OM/.venv/Scripts/python.exe"
      run "dependências Python (requirements.txt)" "$VPY" -m pip install -r "$OM/requirements.txt"
      try_optional "Piper TTS gratuito (sem ele a narração usa provedores na nuvem)" "$VPY" -m pip install piper-tts
    fi
    run "Remotion composer (npm ci)" npm --prefix "$OM/remotion-composer" ci
    if [ -f "$OM/.env" ]; then ok ".env já existe"
    else run ".env criado a partir do exemplo (sem chaves)" cp "$OM/.env.example" "$OM/.env"; fi
  else ko "OpenMontage (falta Python ou python3-venv)"; fi
fi

# 6. Paperclip ---------------------------------------------------------------
if [ "$LIGHT" = 1 ]; then step 6 $N "Paperclip (pulado: --sem-pesados)"
else
  step 6 $N "Paperclip"
  PC_HOME="${KRAKEN_PAPERCLIP_HOME:-$HOME/.paperclip}"
  [ "$DRY_RUN" = 1 ] || link_paperclip_db
  if paperclip_ready "$PC_HOME"; then ok "Paperclip já configurado ($PC_HOME)"
  elif [ "$DRY_RUN" = 1 ]; then
    echo "  [dry-run] npx --yes paperclipai@latest onboard --yes --no-install-service"
    echo "  [dry-run] esperar o servidor ficar pronto e parar o servidor (o Kraken só o liga quando precisar)"
  else
    # Download first, so the database libraries are linked before the server needs them.
    run "Paperclip baixado" npx --yes paperclipai@latest --version && link_paperclip_db
    # onboard --yes saves the config and then serves in the foreground: wait for
    # the ready line, then stop the server we started.
    plog="${TMPDIR:-/tmp}/kraken-paperclip-onboard.log"
    set -- ; [ -n "${KRAKEN_PAPERCLIP_HOME:-}" ] && set -- --data-dir "$PC_HOME"
    # Paperclip refuses its own files when the group can write to them, which is
    # what the umask 002 of Kali, Debian and Ubuntu desktops produces.
    (umask 022; exec npx --yes paperclipai@latest onboard --yes --no-install-service "$@") >"$plog" 2>&1 &
    pid=$!; ready=0
    for _ in $(seq 1 600); do
      if grep -qE "startup recovery complete|Server listening" "$plog" 2>/dev/null; then ready=1; break; fi
      kill -0 "$pid" 2>/dev/null || break
      sleep 1
    done
    stop_tree "$pid"; stop_paperclip_db "$PC_HOME"
    if [ "$ready" = 1 ]; then ok "instância local configurada e testada (servidor desligado)"
    else ko "Paperclip não ficou pronto" "veja o log: $plog"; fi
  fi
fi

# 7. HyperFrames CLI ---------------------------------------------------------
step 7 $N "HyperFrames"
run "CLI em cache (npx hyperframes --version)" npx --yes hyperframes --version

# 8. Doctor ------------------------------------------------------------------
step 8 $N "Doctor"
if [ "$DRY_RUN" = 1 ]; then printf '  [dry-run] bash %s/scripts/doctor.sh\n' "$ROOT"
elif [ -f "$ROOT/scripts/doctor.sh" ]; then KRAKEN_SKIP_HEAVY=$LIGHT bash "$ROOT/scripts/doctor.sh" || ko "doctor encontrou problemas"
else info "doctor ainda não disponível"; fi

summary
[ "$DRY_RUN" = 1 ] || echo "Log completo: $KRAKEN_LOG"
exit "$KRAKEN_FAILS"

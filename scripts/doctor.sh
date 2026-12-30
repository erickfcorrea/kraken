#!/usr/bin/env bash
# Checks that every Kraken tool is ready. Prints ✓/✗ with a hint for each ✗.
# Exit code = number of problems (0 = all good).
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$ROOT/scripts/lib/steps.sh"
cd "$ROOT" || exit 99
echo "Kraken doctor — pasta: $ROOT"

step 1 6 "Pré-requisitos"
if have git; then ok "git"; else ko "git" "rode o setup"; fi
if have node && version_ge "$(node -v | tr -d v)" 24.11.0; then ok "node $(node -v)"; else ko "node ≥ 24.11" "https://nodejs.org/"; fi
PY=$(python_bin || true)
if [ -n "$PY" ]; then ok "python $("$PY" -c 'import platform;print(platform.python_version())')"; else ko "python ≥ 3.10" "https://www.python.org/downloads/"; fi
if have ffmpeg; then ok "ffmpeg"; else ko "ffmpeg" "Windows: winget install Gyan.FFmpeg · macOS: brew install ffmpeg · Linux: sudo apt install ffmpeg"; fi
if is_linux; then
  if have unzip; then ok "unzip"; else ko "unzip" "sudo apt install unzip (o HyperFrames usa para baixar o Chrome dele)"; fi
  if chrome_libs; then ok "bibliotecas do Chrome"; else ko "bibliotecas do Chrome" "sudo apt install chromium (sem elas o HyperFrames não gera vídeo)"; fi
fi
if [ -n "${KRAKEN_HOME:-}" ]; then ok "KRAKEN_HOME=$KRAKEN_HOME"; else ko "KRAKEN_HOME não definido" "rode o setup e abra um terminal novo"; fi

step 2 6 "Submodules"
for s in superpowers hyperframes openmontage paperclip diagram-design yt-dlp taste-skill ui-ux-pro-max awesome-claude-design design-motion-principles design-md-chrome; do
  if [ -e "vendor/$s/.git" ]; then ok "submodule $s"; else ko "submodule $s" "git submodule update --init --recursive"; fi
done

step 3 6 "Plugins do Claude Code"
PLUGS="[]"
if claude_ok; then
  PLUGS=$(claude_json plugin list --json)
  for p in superpowers hyperframes diagram-design taste-skill ui-ux-pro-max kraken; do
    if json_has "$PLUGS" id "$p@"; then ok "plugin $p"; else ko "plugin $p" "rode o setup (etapa 3)"; fi
  done
fi
# Plugins known to override the Kraken/Superpowers flow (a note, not a failure).
vid=$(printf '%s' "$PLUGS" | grep -oE '"id" *: *"vercel@[^"]*"' | head -1 | sed -E 's/.*"([^"]*)"$/\1/')
if [ -n "$vid" ]; then
  info "plugin $vid: em pasta vazia ele manda \"começar a programar imediatamente\", passando por cima do Kraken"
  info "  sem usar a Vercel agora? claude plugin disable $vid (volte com: claude plugin enable $vid)"
fi

step 4 6 "Ferramentas de vídeo"
TPY=".tools-venv/bin/python"; [ -f ".tools-venv/Scripts/python.exe" ] && TPY=".tools-venv/Scripts/python.exe"
if [ -f "$TPY" ] && "$TPY" -m yt_dlp --version >/dev/null 2>&1; then ok "yt-dlp (.tools-venv)"; else ko "yt-dlp" "rode o setup (etapa 4)"; fi
LIGHT="${KRAKEN_SKIP_HEAVY:-0}"; [ "$LIGHT" = 0 ] && LIGHT=""
VPY="vendor/openmontage/.venv/bin/python"; [ -f "vendor/openmontage/.venv/Scripts/python.exe" ] && VPY="vendor/openmontage/.venv/Scripts/python.exe"
if [ -f "$VPY" ] && "$VPY" -c 'import yaml' >/dev/null 2>&1; then ok "OpenMontage (.venv)"
elif [ -n "$LIGHT" ]; then info "OpenMontage pulado (instalação leve)"
else ko "OpenMontage (.venv)" "rode o setup sem --sem-pesados"; fi
if have npx && npx --no-install hyperframes --version >/dev/null 2>&1; then ok "HyperFrames CLI"; else ko "HyperFrames CLI" "npx --yes hyperframes --version"; fi

step 5 6 "Paperclip"
PC_HOME="${KRAKEN_PAPERCLIP_HOME:-$HOME/.paperclip}"
if paperclip_ready "$PC_HOME"; then ok "Paperclip configurado ($PC_HOME)"
elif [ -f "$PC_HOME/instances/default/config.json" ]; then ko "Paperclip configurado, mas sem banco de dados" "rode o setup de novo: ele conserta"
elif [ -n "$LIGHT" ]; then info "Paperclip pulado (instalação leve)"
else ko "Paperclip não configurado" "rode o setup sem --sem-pesados"; fi

step 6 6 "Segurança"
if bash "$ROOT/scripts/scan-secrets.sh" "$ROOT" >/dev/null 2>&1; then ok "nenhum segredo nos arquivos rastreados"; else ko "possíveis segredos rastreados" "bash scripts/scan-secrets.sh"; fi

summary
exit "$KRAKEN_FAILS"

#!/usr/bin/env bash
# Routing eval: fresh Claude Code sessions, one request each; checks which skills
# or agents the session reaches for on its own. Needs a logged-in `claude` CLI and
# the Kraken plugin installed, so it is not part of run-all.sh / CI.
# Usage: bash tests/eval-routing.sh [output-dir] [--save]
# Run it whenever plugin/skills/ changes; --save writes tests/eval-routing.last.md.
set -u
OUT=${1:-$(mktemp -d)}; mkdir -p "$OUT"; work=$(mktemp -d)
# A small existing project: some plugins treat an empty folder as "greenfield,
# start coding immediately", which is not what a real session looks like.
mkdir -p "$work/src" "$work/test"
cat > "$work/package.json" <<'JSON'
{ "name": "meu-app", "version": "1.0.0", "type": "module", "scripts": { "test": "node --test" } }
JSON
printf '# meu-app\n\nApp de exemplo com login.\n' > "$work/README.md"
printf 'export function login(user, pass) {\n  return user === "admin" && pass = "123";\n}\n' > "$work/src/login.js"
printf 'import test from "node:test";\nimport assert from "node:assert";\nimport { login } from "../src/login.js";\ntest("rejeita senha errada", () => { assert.equal(login("admin", "x"), false); });\n' > "$work/test/login.test.js"
(cd "$work" && git init -q && git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm init)
pass=0; fail=0; i=0
# expected-regex (skill/agent names, or NONE) :: request
while IFS= read -r line; do
  [ -z "$line" ] && continue
  want=${line%% :: *}; prompt=${line#* :: }; i=$((i+1))
  # EVAL_ONLY="1 9" runs only those cases
  if [ -n "${EVAL_ONLY:-}" ]; then case " $EVAL_ONLY " in *" $i "*) ;; *) continue;; esac; fi
  f="$OUT/$(printf '%02d' "$i").jsonl"
  (cd "$work" && timeout 240 claude -p "$prompt" --max-turns 3 --output-format stream-json --verbose </dev/null >"$f" 2>&1)
  got=$(grep -oE '"name":"(Skill|Agent|Task)","input":\{"(skill|subagent_type|description)":"[^"]+"' "$f" | sed -E 's/.*:"([^"]+)"$/\1/' | sort -u | tr '\n' ' ')
  if [ "$want" = NONE ]; then
    case "$got" in *kraken*|*superpowers*|*hyperframes*|*diagram-design*) ok=0;; *) ok=1;; esac
  else
    printf '%s' "$got" | grep -qE "$want" && ok=1 || ok=0
  fi
  if [ "$ok" = 1 ]; then pass=$((pass+1)); mark="✓"; else fail=$((fail+1)); mark="✗"; fi
  printf '%s %-70s → %s\n' "$mark" "$prompt" "${got:-(nenhuma)}" | tee -a "$OUT/placar.txt"
done <<'CASES'
kraken-dev|superpowers:brainstorming :: faz um app de lista de tarefas em React
kraken-design|design-taste-frontend|ui-ux-pro-max :: minha landing page está com cara de feita por IA, deixa ela com visual profissional
kraken-video|hyperframes :: quero um vídeo de demonstração de um projeto meu
NONE :: qual é a capital da França?
kraken:kraken |kraken-dev :: cria um site para minha padaria e depois um vídeo de lançamento dele
kraken-diagramas|diagram-design :: faz um diagrama da arquitetura de um sistema de login com OAuth
slideshow|kraken-video :: monta uma apresentação de slides sobre meu produto para eu apresentar ao vivo na reunião
kraken-marketing|divulgar-projeto|marketing: :: quero divulgar meu projeto open source nas redes sociais
kraken-operacoes :: quero montar um time de agentes de IA para cuidar do suporte do meu app
systematic-debugging|kraken-dev :: o teste de login do meu projeto está falhando e não sei por quê
kraken-video :: preciso dublar um vídeo meu do português para o inglês
kraken-dev|requesting-code-review|kraken-revisor :: revisa o código da minha última mudança antes de eu juntar
kraken-video :: baixa o áudio de uma live que eu mesmo gravei no meu canal do YouTube, para usar de referência
kraken-diagramas|diagram-design :: deixa esse diagrama mermaid bonito para o README: graph TD; Usuario-->API; API-->Banco
NONE :: me explica rapidinho o que é uma API REST
kraken-video :: corta meu podcast de uma hora em vários vídeos curtos para o Instagram
kraken:kraken |kraken-diagramas|kraken-video :: faz um vídeo explicando como o login do meu app funciona, com um diagrama do fluxo
CASES
echo "resultado: $pass de $((pass+fail)) (transcrições em $OUT)"
# --save (2nd arg) records the scoreboard in the repo, so changes to skills carry their eval.
if [ "${2:-}" = --save ]; then
  { echo "# Última avaliação de roteamento"; echo; echo "Data: $(date +%F) · resultado: $pass de $((pass+fail))"; echo; echo '```'; cat "$OUT/placar.txt"; echo '```'; } > "$(dirname "$0")/eval-routing.last.md"
fi
[ "$fail" = 0 ]

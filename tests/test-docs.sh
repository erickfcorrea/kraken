#!/usr/bin/env bash
. "$(dirname "$0")/lib.sh"
for f in GUIA-MESTRE.md NOVO-COMPUTADOR.md; do assert_file "$f"; done
for h in "## Filosofia" "## Fluxo padrão" "## Receitas" "## Combinações" "## Onde ficam as saídas" "## Segurança e custos"; do
  assert_contains GUIA-MESTRE.md "$h"; done
for r in "vídeo de divulgação de um projeto" "app do zero" "diagrama de arquitetura" "série de posts com vídeo" "montar time de agentes"; do
  assert_contains GUIA-MESTRE.md "$r"; done
for h in "## Para o usuário" "## Para o Claude" "## Como confirmar que funcionou"; do assert_contains NOVO-COMPUTADOR.md "$h"; done
assert_contains NOVO-COMPUTADOR.md "git clone --recurse-submodules https://github.com/erickfcorrea/kraken"
assert_contains NOVO-COMPUTADOR.md "leia NOVO-COMPUTADOR.md e configure tudo"
for f in GUIA-MESTRE.md NOVO-COMPUTADOR.md; do
  [ -f "$f" ] || continue
  for p in $(grep -oE 'scripts/[A-Za-z/._-]+\.(sh|ps1)' "$f" | sort -u); do
    [ -f "$p" ] && pass "$f → $p exists" || fail "$f mentions missing $p"; done
  for s in $(grep -oE 'kraken-[a-z0-9]+(-[a-z0-9]+)*' "$f" | sort -u); do
    if [ -d "plugin/skills/$s" ] || [ -f "plugin/agents/$s.md" ]; then pass "$f → $s exists"; else fail "$f mentions unknown $s"; fi; done
  grep -qE 'C:\\Users|C:/Users|/Users/[A-Za-z]|/home/[a-z]' "$f" && fail "$f has absolute user path" || pass "$f no user paths"
done
finish

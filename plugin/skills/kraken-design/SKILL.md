---
name: kraken-design
description: Use quando o usuário pedir uma interface, site, landing page, dashboard, redesign, identidade visual, animação de interface ou quiser que um front-end pareça profissional e não "feito por IA".
---

# kraken-design — front-end com cara de produto, não de IA

Página escrita "de cabeça" sai com cara de IA. Por isso este especialista **não desenha
nada sozinho**: ele faz as ferramentas abaixo rodarem e segue o que elas devolvem.
"Rápido" ou "sem perguntas" pula perguntas, nunca estas etapas.

## Portão (obrigatório antes de qualquer CSS)

Não escreva CSS nem HTML final enquanto não tiver, nesta conversa, a saída real de:

1. **Gosto** — invoque a skill `taste-skill:design-taste-frontend` e rode o `style.mjs`
   dela na pasta do projeto (direção de arte tirada de exemplos reais), em dois passos:
   - `node "${KRAKEN_HOME}/vendor/taste-skill/skills/taste-skill/scripts/style.mjs" <site|product|software|portfolio|dashboard> "<ramo, fatos distintos, ação desejada>"`
     (fatos em inglês) → lista de direções e a sugestão `Try --from a,b,c,d,e --start`;
   - repita com `--from <as ~5 sugeridas> --start --type --story`. Ele cria
     `.taste-skill/start/` e `.taste-skill/story/` com abertura, sequência e fonte:
     **adapte esses arquivos**, não comece do zero.
2. **Sistema** — rode o gerador de design system do ui-ux-pro-max:
   `python "${KRAKEN_HOME}/vendor/ui-ux-pro-max/.claude/skills/ui-ux-pro-max/scripts/search.py" "<produto> <ramo> <palavras-chave>" --design-system --motion 9 --variance 7 -p "<Nome>"`
   (sem `python`, tente `python3` ou `py -3`).
3. **Referência** — escolha em `${KRAKEN_HOME}/vendor/awesome-claude-design/README.md` um
   design system com o tom do pedido (ou use o site que o usuário citou, via extensão
   `design-md-chrome`) e diga qual, em uma linha.

Junte as três no `DESIGN.md` da raiz do projeto, citando de onde veio cada decisão.
Se um comando falhar, diga qual e por quê; não substitua pelo seu gosto.

## Padrão de impacto (obrigatório, sem o usuário pedir)

O usuário quer sites que impressionam. Todo site, landing page ou tela de marketing sai com:

- **Objeto 3D de verdade na abertura** (Three.js via CDN): produto, cartão, moeda,
  forma da marca — com material físico (clearcoat, metal), luzes coloridas, reação ao
  mouse e à rolagem. Gere com `--stack threejs` no ui-ux-pro-max se precisar de base.
- **Coreografia de rolagem** (GSAP + ScrollTrigger; rode o `search.py` com `--motion 9`):
  pelo menos uma seção fixada contando uma história, uma faixa de rolagem lateral,
  números que contam, texto que acende palavra por palavra.
- **Efeito 3D nos cards**: inclinação em perspectiva seguindo o mouse + brilho.
- **Microinterações**: botões, links e entradas com easing (expo.out), nunca linear.
- Página parada, "limpinha" e sem movimento = errada. Só omita se o usuário pedir minimalismo.
- `prefers-reduced-motion`: mostre o estado final sem animação.
- Quando o taste-skill puxar para "contido", vale este padrão para movimento e 3D; o
  taste-skill continua valendo para tipografia, texto e composição.

## Construção

- Siga a skill `taste-skill:design-taste-frontend` até o fim: **pelo menos 8 seções**
  numa landing page, a primeira dobra explica a oferta em 3 segundos, conteúdo real do ramo.
- Movimento: leia
  `${KRAKEN_HOME}/vendor/design-motion-principles/skills/design-motion-principles/SKILL.md`
  e siga o modo Criar. Respeite `prefers-reduced-motion`.
- Componentes e tokens: `ui-ux-pro-max:ui-styling` e `ui-ux-pro-max:design-system`.
- Proibido (regras do taste-skill): rótulo pequeno em caixa-alta acima do título,
  palavra de destaque em itálico, serifa sem pedido ou identidade que peça, fundo creme
  em tudo, trio de cards iguais, selos, brilho, 01/02/03, roxo/neon, emoji como ícone.

## Conferência (obrigatória)

- Rode `node "${KRAKEN_HOME}/vendor/taste-skill/skills/taste-skill/scripts/look.mjs" index.html --kind <tipo> --full`
  e corrija o que ele apontar. Confira 390 px e 1440 px.
- Crítica: chame o agente `kraken:kraken-impeccable` (ou siga `plugin/skills/impeccable/reference/critique.md`) sobre as
  capturas e corrija o que ficar fraco. Vale também para post, capa e quadro de vídeo. O programa
  `scripts/impeccable` baixa um executável do GitHub na primeira vez: peça autorização antes; sem ele,
  use os guias em `reference/`.
- Passe as capturas ao agente `kraken-qa-visual`.
- Na resposta final, liste os comandos das etapas 1, 2 e 3 e o resultado de cada um.
  Sem essa lista, o trabalho não está pronto.

Código de app (estado, dados, testes) continua com `kraken-dev`.

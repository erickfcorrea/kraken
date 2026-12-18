---
name: kraken-design
description: Use quando o usuário pedir uma interface, site, landing page, dashboard, redesign, identidade visual, animação de interface ou quiser que um front-end pareça profissional e não "feito por IA".
---

# kraken-design — front-end com cara de produto, não de IA

Cinco projetos, cada um para uma etapa. Use na ordem abaixo; pule a etapa que o pedido não precisa.

| Etapa | Ferramenta | Para quê |
|---|---|---|
| 1. Referência | `awesome-claude-design` (68 arquivos `DESIGN.md`) ou `design-md-chrome` | começar de um design system real, nunca de página em branco |
| 2. Sistema | `ui-ux-pro-max:ui-ux-pro-max` | estilo, paleta, tipografia, componentes e tokens coerentes |
| 3. Gosto | `taste-skill:design-taste-frontend` | tirar o visual genérico; uma direção visual forte e conferida no navegador |
| 4. Movimento | `design-motion-principles` | animação, transição e easing com propósito (modos Criar e Auditar) |
| 5. Conferência | agente `kraken-qa-visual` | capturas da página em celular e desktop; texto cortado, contraste, sobreposição |

## Como usar cada um

- **Referência do usuário primeiro.** Se ele citou um site de que gosta, peça para usar a
  extensão `design-md-chrome` (pasta `${KRAKEN_HOME}/vendor/design-md-chrome`, carregue em
  `chrome://extensions` → Modo do desenvolvedor → Carregar sem compactação) e salvar o
  `DESIGN.md` na raiz do projeto. Sem referência: escolha em
  `${KRAKEN_HOME}/vendor/awesome-claude-design/README.md` um design system com o tom do pedido
  e diga qual escolheu e por quê, em uma linha.
- **DESIGN.md na raiz do projeto** é a fonte da verdade de cor, tipo e espaçamento. Crie ou
  atualize antes de escrever CSS.
- **Sistema:** invoque `ui-ux-pro-max:ui-ux-pro-max` para paleta, par de fontes e
  componentes. Skills irmãs: `ui-ux-pro-max:design-system` (tokens),
  `ui-ux-pro-max:ui-styling` (shadcn/Tailwind), `ui-ux-pro-max:brand`,
  `ui-ux-pro-max:banner-design`, `ui-ux-pro-max:slides`.
- **Gosto:** invoque `taste-skill:design-taste-frontend` para landing page, portfólio,
  página de produto e dashboard. Textos da página: `taste-skill:taste-copywriting`.
- **Movimento:** leia `${KRAKEN_HOME}/vendor/design-motion-principles/skills/design-motion-principles/SKILL.md`
  e siga o modo certo (Criar ou Auditar). Respeite `prefers-reduced-motion`.
- **Plugin `frontend-design`**, se instalado, complementa a etapa 3.

## Regras

- Nada de fontes, cores e sombras "padrão de IA" (gradiente roxo, cards iguais, emoji como ícone).
- Conteúdo real ou plausível do negócio do usuário; nunca "Lorem ipsum".
- Responsivo: confira 390 px (celular) e 1440 px (desktop) antes de entregar.
- Código de app (estado, dados, testes) continua com `kraken-dev`: este especialista cuida
  da aparência e do movimento.

# Catálogo do Kraken: pedido → ferramenta exata

O roteador (`kraken:kraken`) consulta este catálogo para montar o plano de cada
pedido. Cada linha diz o que o usuário pede e qual skill, pipeline ou comando
resolve. Os nomes `ferramenta:skill` são invocados com a ferramenta Skill.

## Desenvolvimento (Superpowers)

| O usuário pede | Use |
|---|---|
| criar algo novo: app, feature, componente, site, script | `superpowers:brainstorming` |
| design aprovado, falta o passo a passo | `superpowers:writing-plans` |
| executar um plano com revisão a cada tarefa | `superpowers:subagent-driven-development` |
| executar um plano aqui mesmo, revisão no fim | `superpowers:executing-plans` |
| escrever ou mudar código (sempre) | `superpowers:test-driven-development` |
| bug, erro, teste falhando, "não funciona" | `superpowers:systematic-debugging` |
| várias tarefas independentes ao mesmo tempo | `superpowers:dispatching-parallel-agents` |
| isolar o trabalho do resto do repositório | `superpowers:using-git-worktrees` |
| "está pronto?", antes de afirmar que terminou | `superpowers:verification-before-completion` |
| revisar o código antes de juntar | `superpowers:requesting-code-review` + agente `kraken:kraken-revisor` |
| recebeu comentários de revisão | `superpowers:receiving-code-review` |
| terminar: merge, PR ou descartar | `superpowers:finishing-a-development-branch` |
| criar ou editar uma skill | `superpowers:writing-skills` |
| "por que a sessão deu errado?" | `superpowers:diagnosing-superpowers` |
| como usar as skills (carrega sozinha) | `superpowers:using-superpowers` |

## Vídeo (HyperFrames, OpenMontage, yt-dlp)

| O usuário pede | Use |
|---|---|
| vídeo de demo de um projeto, site ou app | `hyperframes:hyperframes` |
| comandos: criar, checar, prévia, renderizar | `hyperframes:hyperframes-cli` |
| apresentação/slides para apresentar ao vivo | `hyperframes:slideshow` |
| transições, títulos, overlays, gráficos prontos | `hyperframes:hyperframes-registry` |
| música, efeitos sonoros, ícones, logos, voz, avatar | `hyperframes:media-use` |
| um vídeo a partir de um design no Figma | `hyperframes:figma` |
| recriar/editar um vídeo existente | `hyperframes:reverse-any-video` |
| episódio num estilo pronto (explicativo, finanças, ciência) | `hyperframes:style-sampling` |
| trazer um projeto Remotion para o HyperFrames | `hyperframes:remotion-to-hyperframes` |
| vídeo "Wrapped" do histórico de agentes | `hyperframes:hyperframes` (exemplo `community/agent-wrapped`) |
| explicativo animado com narração | OpenMontage `animated-explainer` |
| animação (motion graphics longa) | OpenMontage `animation` |
| personagem animado contando uma história | OpenMontage `character-animation` |
| porta-voz/avatar falando | OpenMontage `avatar-spokesperson` |
| vídeo cinematográfico, trailer | OpenMontage `cinematic` |
| vários cortes curtos de um vídeo longo | OpenMontage `clip-factory` |
| documentário com imagens de arquivo | OpenMontage `documentary-montage` |
| mistura de gravação real e cenas geradas | OpenMontage `hybrid` |
| dublar ou traduzir um vídeo | OpenMontage `localization-dub` |
| transformar podcast em vídeos | OpenMontage `podcast-repurpose` |
| demo gravada da tela com narração | OpenMontage `screen-demo` |
| pessoa falando para a câmera, editado | OpenMontage `talking-head` |
| baixar um vídeo ou áudio de referência | yt-dlp (`kraken-video`) |
| renderização longa sem conversa | agente `kraken:kraken-render` |
| conferir quadros e procurar defeitos visuais | agente `kraken:kraken-qa-visual` |

## Diagramas (diagram-design)

| O usuário pede | Use |
|---|---|
| diagrama de qualquer tipo (54 tipos) | `diagram-design:diagram-design` |
| redesenhar um Mermaid | `diagram-design:import-mermaid` |
| redesenhar um draw.io | `diagram-design:import-drawio` |
| redesenhar um Excalidraw | `diagram-design:import-excalidraw` |
| redesenhar um PlantUML | `diagram-design:import-plantuml` |
| exportar para SVG, PNG ou PDF | `diagram-design:export-diagram` |
| salvar ou trocar a marca de um cliente | `diagram-design:profile` |
| checar se o diagram-design está pronto | `diagram-design:doctor` |

## Design de front-end (taste-skill, ui-ux-pro-max e outros)

| O usuário pede | Use |
|---|---|
| site, landing page, portfólio ou dashboard com cara profissional | `kraken-design` → `taste-skill:design-taste-frontend` |
| paleta, par de fontes, estilo e componentes | `ui-ux-pro-max:ui-ux-pro-max` |
| tokens de design (primitivo → semântico → componente) | `ui-ux-pro-max:design-system` |
| componentes shadcn/ui e Tailwind | `ui-ux-pro-max:ui-styling` |
| identidade e voz da marca | `ui-ux-pro-max:brand` |
| banner para redes, anúncio ou hero | `ui-ux-pro-max:banner-design` |
| textos da página (títulos, chamadas) | `taste-skill:taste-copywriting` |
| começar de um design system pronto | `kraken-design` → `awesome-claude-design` (68 `DESIGN.md`) |
| copiar o estilo de um site que o usuário gosta | `kraken-design` → extensão `design-md-chrome` |
| animação, transição, easing; revisar animações | `kraken-design` → `design-motion-principles` |

## Operações (Paperclip)

| O usuário pede | Use |
|---|---|
| montar uma "empresa"/time de agentes | `kraken:kraken-operacoes` |
| distribuir um plano entre agentes do time | `kraken:kraken-operacoes` (skill `paperclip-converting-plans-to-tasks` dos agentes) |
| tarefas recorrentes, metas, orçamento de agentes | `kraken:kraken-operacoes` |

## Marketing e pesquisa

| O usuário pede | Use |
|---|---|
| divulgar um projeto, lançamento, campanha | `kraken:kraken-marketing` |
| posts para várias redes de uma vez | agente `kraken:kraken-redator` (um por rede, em paralelo) |
| levantar material, concorrentes, referências | agente `kraken:kraken-pesquisa` |

## Combinações prontas

| O usuário pede | Plano |
|---|---|
| "faz um app/site e um vídeo de lançamento" | `kraken-dev` + `kraken-design` → `kraken-video` (HyperFrames) |
| "deixa meu site bonito / com cara profissional" | `kraken-design` → `kraken-qa-visual` |
| "faz um vídeo do meu projeto" | `kraken-pesquisa` (lê o projeto) → `kraken-video` → `kraken-qa-visual` |
| "documenta a arquitetura" | `kraken-diagramas` → README do projeto |
| "divulga meu projeto" | `kraken-marketing` → `kraken-diagramas` + `kraken-video` → `kraken-redator` |
| "apresentação do projeto para uma reunião" | `kraken-pesquisa` → `hyperframes:slideshow` (+ `kraken-diagramas` para os gráficos) |
| "explica como funciona com um vídeo" | `kraken-diagramas` (SVG) → OpenMontage `animated-explainer` |
| "planeja e entrega com um time de agentes" | `superpowers:writing-plans` → `kraken-operacoes` |
| "corrige o bug e me mostra" | `superpowers:systematic-debugging` → `kraken-qa-visual` (se for visual) |

## Complementos (use quando a sessão tiver)

Outros plugins que o usuário pode ter instalado. Use só se aparecerem na lista
de skills da sessão.

| O usuário pede | Complemento |
|---|---|
| visual caprichado de interface (além do `kraken-design`) | `frontend-design:frontend-design` |
| abrir a página e conferir se funciona | `browser-automation`, `run` ou `claude-in-chrome` |
| publicar na Vercel | skills `vercel:*` (ex.: `vercel:deploy`) |
| documento Word, planilha, apresentação PowerPoint, PDF | skills `docx`, `xlsx`, `pptx`, `pdf` |
| gráfico ou painel de dados | `dataviz` |
| plano de campanha, conteúdo, e-mails, SEO | skills `marketing:*` |
| especificação de produto, roadmap, sprint | skills `product-management:*` |
| decisão de arquitetura, incidente, documentação técnica | skills `engineering:*` |
| tarefas e memória do dia a dia | skills `productivity:*` |

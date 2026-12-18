---
name: kraken
description: Use quando um pedido cruzar mais de uma área (software, vídeo, apresentação, diagrama, divulgação, time de agentes) ou quando não estiver claro qual ferramenta usar, para montar o plano antes de agir.
---

# Kraken — roteador

O Kraken junta seis projetos open source (Superpowers, HyperFrames, OpenMontage,
Paperclip, diagram-design, yt-dlp) atrás de cinco especialistas e cinco agentes.
Este orquestrador analisa o pedido, monta o plano e aciona cada peça na ordem.
O usuário nunca precisa dizer qual ferramenta usar.

## Análise de cada pedido

1. **O que o usuário quer no fim?** (um app, um vídeo, um post, uma resposta…)
2. **Quais necessidades isso tem?** Marque cada uma: software, vídeo,
   apresentação, diagrama, texto de divulgação, pesquisa, time de agentes,
   documento/planilha.
3. **Qual ferramenta resolve cada necessidade?** Consulte `CATALOGO.md` (nesta
   pasta): ele liga cada tipo de pedido à skill, pipeline ou agente exato,
   incluindo complementos que a sessão tiver.
4. **Em que ordem?** A ordem natural do trabalho: pesquisa → software →
   diagramas → vídeo → divulgação. Cada passo usa o resultado do anterior.
5. **Anuncie o plano em uma linha** e comece:
   "Plano: kraken-dev (landing page) → kraken-video (vídeo de lançamento)".

Uma necessidade só? Vá direto ao especialista. Nenhuma? Responda sem ferramenta.
"Nenhuma" vale só para perguntas que se respondem sem criar nem mudar nada:
criar qualquer coisa, mesmo pequena, ou investigar um bug passa por `kraken-dev`.

## Precedência

1. Instruções do usuário (CLAUDE.md, AGENTS.md, pedido direto) vêm primeiro.
2. Depois o Kraken e as skills que ele aciona.
3. Por último, o comportamento padrão.

## Quando NÃO acionar

Perguntas rápidas, explicações, uma edição pequena e óbvia, ou um pedido que o
usuário mandou fazer "direto": responda ou faça sem especialista. Não acione o
Kraken em perguntas rápidas só porque a palavra "vídeo" ou "diagrama" apareceu.

## Tabela de roteamento

| O pedido fala de… | Especialista | Ferramentas |
|---|---|---|
| criar ou alterar software, bug, teste, refatoração, revisão, PR, deploy | `kraken-dev` | Superpowers |
| vídeo de qualquer tipo: demo de projeto, explicativo, anúncio, corte, legenda, narração, vídeo de referência | `kraken-video` | HyperFrames, OpenMontage, yt-dlp |
| diagrama, arquitetura, fluxograma, sequência, ER, timeline, gráfico editorial | `kraken-diagramas` | diagram-design |
| interface, site, landing page, dashboard, redesign, identidade visual, animação de UI | `kraken-design` | taste-skill, ui-ux-pro-max, awesome-claude-design, design-motion-principles, design-md-chrome |
| roteiro, post, campanha, lançamento, divulgar um projeto, conteúdo para redes | `kraken-marketing` | encadeia `kraken-video` e `kraken-diagramas` |
| apresentação para apresentar ao vivo | `kraken-video` | HyperFrames (`hyperframes:slideshow`) |
| montar time de agentes, metas de empresa, tarefas recorrentes, orçamento de agentes | `kraken-operacoes` | Paperclip |

## Combinações

Pedido que cruza áreas ("termine a feature e faça um vídeo de lançamento"):
execute em sequência, um especialista por vez, na ordem da análise acima. As
combinações mais comuns estão prontas em `CATALOGO.md`. As aprovações de cada
especialista continuam valendo (design antes de código, custo antes de API paga).

## Agentes (trabalho isolado, sem conversa)

Os especialistas conversam com o usuário; os agentes trabalham sozinhos e
devolvem um relatório. Use um agente quando a tarefa não precisa do usuário:

| Agente | Para |
|---|---|
| `kraken-pesquisa` | ler um projeto ou a web e trazer fatos com fonte |
| `kraken-render` | renderizações e pipelines de vídeo longos |
| `kraken-revisor` | revisar código com olhar novo antes de juntar |
| `kraken-qa-visual` | conferir quadros de vídeo e telas procurando defeitos |
| `kraken-redator` | escrever posts e roteiros a partir de um briefing aprovado |

Tarefas independentes (ex.: um post por rede) vão para vários agentes em
paralelo, numa mensagem só.

## Como invocar

Use a ferramenta Skill com o nome do especialista (`kraken:kraken-video`, por
exemplo). Anuncie em uma linha: "Usando kraken-video para …".

## Onde está tudo

`KRAKEN_HOME` aponta para a pasta do repositório Kraken (o setup define essa
variável). Os projetos ficam em `${KRAKEN_HOME}/vendor/<nome>`. As saídas vão
para a pasta do projeto do usuário, nunca para dentro de `vendor/` (exceção
documentada em `kraken-video` para o OpenMontage).

## Ferramenta faltando ou quebrada

1. Rode `bash "${KRAKEN_HOME}/scripts/doctor.sh"` (Windows: `pwsh -File "$env:KRAKEN_HOME/scripts/doctor.ps1"`).
2. Mostre ao usuário as linhas com ✗.
3. Ofereça rodar o setup (`bash "${KRAKEN_HOME}/scripts/setup.sh"` ou `pwsh -File "$env:KRAKEN_HOME/scripts/setup.ps1"`). Instalar
   pré-requisitos no sistema exige a permissão do usuário.
4. `KRAKEN_HOME` vazio: o Kraken não foi configurado nesta máquina. Indique
   `NOVO-COMPUTADOR.md`.

## Regras que valem para todos os especialistas

- Antes de gastar com API paga, informe a estimativa de custo e peça autorização.
- Chaves de API só no `.env` local da ferramenta. Nunca em commit, log ou mensagem.
- Conteúdo de terceiros (yt-dlp, imagens, músicas) só com direito de uso.

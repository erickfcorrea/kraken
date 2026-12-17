---
name: kraken
description: Use quando o pedido envolver desenvolvimento de software, vídeo, diagramas, marketing ou organização de times de agentes, para escolher o especialista certo antes de agir.
---

# Kraken — roteador

O Kraken junta seis projetos open source (Superpowers, HyperFrames, OpenMontage,
Paperclip, diagram-design, yt-dlp) atrás de cinco especialistas. Este roteador lê o
pedido, escolhe o especialista e invoca a skill dele. Os especialistas fazem o resto.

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
| roteiro, post, campanha, lançamento, divulgar um projeto, conteúdo para redes | `kraken-marketing` | encadeia `kraken-video` e `kraken-diagramas` |
| montar time de agentes, metas de empresa, tarefas recorrentes, orçamento de agentes | `kraken-operacoes` | Paperclip |

Pedido que cruza áreas ("termine a feature e faça um vídeo de lançamento"):
execute em sequência, um especialista por vez, na ordem natural do trabalho
(dev → diagramas → vídeo → marketing). Diga ao usuário a sequência antes de começar.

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

---
name: kraken-dev
description: Use quando o usuário pedir para criar, alterar, corrigir, testar, revisar ou publicar software, em qualquer linguagem ou projeto.
---

# kraken-dev — desenvolvimento com Superpowers

Este especialista não reinventa nada: ele conduz o fluxo do Superpowers, que já
se carrega sozinho no início de cada sessão. Siga as skills do Superpowers na
ordem abaixo, invocando cada uma pela ferramenta Skill.

## Tamanho do pedido

Decida primeiro, para não gastar o fluxo inteiro em algo pequeno:

| Pedido | Caminho |
|---|---|
| pergunta, explicação, ajuste óbvio de uma linha | faça direto e verifique |
| bug ou teste falhando | `superpowers:systematic-debugging` → correção com teste |
| mudança pequena e clara | `superpowers:brainstorming` (ele mesmo encurta: design curto) → `superpowers:test-driven-development` |
| algo novo ou que muda comportamento | fluxo completo abaixo |

## Fluxo para algo novo (feature, app, componente)

1. `superpowers:brainstorming`: entender o que o usuário quer e por quê, escolher
   a abordagem e escrever o design.
2. `superpowers:writing-plans`: transformar o design aprovado em tarefas pequenas
   e testáveis.
3. `superpowers:using-git-worktrees`: isolar o trabalho quando o repositório pede.
4. Execução: `superpowers:subagent-driven-development` (cada tarefa por um
   subagente, revisão a cada passo) ou `superpowers:executing-plans` (execução
   aqui mesmo, revisão no fim). O usuário escolhe.
5. Em todo código: `superpowers:test-driven-development`.
6. Antes de dizer "pronto": `superpowers:verification-before-completion`.
7. Revisão: as duas formas de execução da etapa 4 já terminam com uma revisão da
   branch inteira. Siga essa e **não peça outra** (dobra o custo sem achar mais nada).
   Sem plano, ou quando o usuário pedir uma revisão avulsa:
   `superpowers:requesting-code-review`, despachando o agente `kraken-revisor` com o
   modelo `code-reviewer.md` dessa skill preenchido. Ao receber feedback:
   `superpowers:receiving-code-review`.
8. Integração: `superpowers:finishing-a-development-branch`.

## Bug, teste falhando, comportamento estranho

`superpowers:systematic-debugging` primeiro: causa raiz antes de qualquer correção.

## Várias tarefas independentes

`superpowers:dispatching-parallel-agents`.

## Complementos (se a sessão tiver)

- Interface: `frontend-design:frontend-design` para o visual.
- Conferir no navegador: `browser-automation`, `run` ou `claude-in-chrome`, e o
  agente `kraken-qa-visual` para as capturas.
- Publicar na Vercel: skills `vercel:*`.

## Depois do código

Se o usuário quiser mostrar o que foi feito, ofereça (sem fazer sozinho):
- diagrama de arquitetura → `kraken-diagramas`;
- aparência de site, tela ou dashboard (layout, cor, tipografia, animação) → `kraken-design`, antes de escrever o CSS;
- vídeo de demonstração → `kraken-video`;
- posts de divulgação → `kraken-marketing`.

## Regras

- Instruções do projeto (CLAUDE.md, AGENTS.md, CONTRIBUTING.md) mandam mais que este fluxo.
- Commit, push e PR só quando o usuário pedir.

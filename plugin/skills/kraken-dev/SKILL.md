---
name: kraken-dev
description: Use quando o usuário pedir para criar, alterar, corrigir, testar, revisar ou publicar software, em qualquer linguagem ou projeto.
---

# kraken-dev — desenvolvimento com Superpowers

Este especialista não reinventa nada: ele conduz o fluxo do Superpowers, que já
se carrega sozinho no início de cada sessão. Siga as skills do Superpowers na
ordem abaixo, invocando cada uma pela ferramenta Skill.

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
7. Revisão: `superpowers:requesting-code-review`. Ao receber feedback:
   `superpowers:receiving-code-review`.
8. Integração: `superpowers:finishing-a-development-branch`.

## Bug, teste falhando, comportamento estranho

`superpowers:systematic-debugging` primeiro: causa raiz antes de qualquer correção.

## Várias tarefas independentes

`superpowers:dispatching-parallel-agents`.

## Depois do código

Se o usuário quiser mostrar o que foi feito, ofereça (sem fazer sozinho):
- diagrama de arquitetura → `kraken-diagramas`;
- vídeo de demonstração → `kraken-video`;
- posts de divulgação → `kraken-marketing`.

## Regras

- Instruções do projeto (CLAUDE.md, AGENTS.md, CONTRIBUTING.md) mandam mais que este fluxo.
- Commit, push e PR só quando o usuário pedir.

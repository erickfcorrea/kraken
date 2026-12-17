---
name: kraken-operacoes
description: Use quando o usuário quiser montar um time de agentes de IA, definir metas e orçamento de agentes, criar tarefas recorrentes ou acompanhar uma "empresa de agentes" no Paperclip.
---

# kraken-operacoes — times de agentes com Paperclip

O Paperclip é um servidor local com painel web que organiza agentes de IA como
uma empresa: organograma, metas, tarefas, orçamento e histórico. Aqui o Claude
**gerencia o Paperclip por fora**: liga, configura e acompanha.

## Primeira vez

1. Confira Node ≥ 24.11 (`node -v`).
2. `npx paperclipai onboard --yes` cria a instância local (o setup completo do
   Kraken já faz isso; rode de novo só se o doctor indicar falha).
3. `npx paperclipai doctor` para conferir.

## Ligar e abrir o painel

- `npx paperclipai run` inicia o servidor. Rode em segundo plano e mostre ao
  usuário a URL do painel que o comando imprimir.
- O servidor só fica ligado enquanto for necessário. Para desligar, pare o
  processo que você iniciou (pelo id dele).

## Montar uma empresa de agentes

1. Pergunte o objetivo do usuário (ex.: "lançar meu app e chegar a 100 usuários").
2. Proponha o time (cargos, responsabilidades, modelo/harness de cada um e
   orçamento mensal). Aprovação do usuário.
3. Crie empresa, agentes, metas e tarefas pelo painel ou pela CLI
   (`npx paperclipai --help` lista os comandos; `company import`/`company export`
   para modelos prontos). Use sempre `npx paperclipai` para argumentos com texto
   livre (é a forma segura recomendada pelo projeto).
4. Os agentes contratados podem ser instâncias do Claude Code. Para dar a um
   deles as skills internas do Paperclip:
   `npx paperclipai agent local-cli <agente> --company-id <id>`.
   Essas skills (`paperclip*`) são para os agentes contratados, não para esta conversa.

## Plano do Superpowers → tarefas do time

Já existe um plano (`docs/superpowers/plans/…`)? Os agentes do time têm a skill
`paperclip-converting-plans-to-tasks`: crie uma tarefa só onde houver um dono
diferente, trabalho paralelo de verdade ou uma dependência real, e ligue as
dependências. Não crie uma tarefa por passo do plano.

## Acompanhar

Mostre ao usuário: tarefas abertas, bloqueios, gastos versus orçamento. Peça
aprovação antes de aumentar orçamento ou contratar novos agentes.

## Regras

- Chaves e tokens do Paperclip (`PAPERCLIP_API_KEY` e afins) nunca aparecem em
  mensagens, logs ou commits.
- Gastos de agentes são reais: confirme orçamento com o usuário.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/kraken-banner-dark.svg">
    <img src="../../assets/kraken-banner-light.svg" alt="Kraken — um plugin, seis especialistas e seis times de agentes" width="100%">
  </picture>
</p>

<p align="center"><a href="../../README.md">English</a> | <b>Português (Brasil)</b> | <a href="README.es.md">Español</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a> | <a href="README.fr.md">Français</a> | <a href="README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>Um plugin do Claude Code. Seis especialistas. Seis times de agentes que sabem a hora de agir.</b></p>

> Tradução do README em inglês. Em caso de diferença, vale a [versão em inglês](../../README.md).

## O que é o Kraken

O Kraken transforma ótimos projetos open source em **um único plugin do Claude Code**. Você pede com suas palavras e um roteador escolhe o especialista certo: desenvolver software, fazer vídeos, desenhar diagramas, divulgar um projeto ou comandar um time de agentes de IA.

As ferramentas grandes ficam em `vendor/` como **git submodules**: você sempre recebe o trabalho mais recente dos autores originais. As skills menores moram dentro do plugin, então um repositório só basta. Cada uma mantém a própria licença e o crédito.

## Os tentáculos

|  | Especialista | Peça… | Usa | Licença |
|---|---|---|---|---|
| <img src="../../assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | apps, funcionalidades, correções, testes, revisões | Superpowers | MIT |
| <img src="../../assets/icons/video.svg" width="28" alt=""> | `kraken-video` | vídeos de demo, explicativos, legendas, vídeos verticais | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="../../assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | arquitetura, fluxogramas, timelines, gráficos | diagram-design | MIT |
| <img src="../../assets/icons/design.svg" width="28" alt=""> | `kraken-design` | sites, landing pages, dashboards, identidade visual | taste-skill · ui-ux-pro-max · Impeccable | MIT · Apache-2.0 |
| <img src="../../assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | roteiros de lançamento, posts, campanhas, preço, oferta, funil | quatro times de agentes + vídeo + diagramas | — |
| <img src="../../assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | times de agentes de IA com metas e orçamento | Paperclip | MIT |

## Como funciona

<p align="center"><img src="../../assets/architecture.svg" alt="Como o Kraken direciona um pedido" width="100%"></p>

1. Um **hook de SessionStart** carrega uma tabela curta de orquestração em toda sessão do Claude Code.
2. O Claude analisa **todo pedido** e decide quais ferramentas ele precisa: nenhuma, uma ou várias. Você nunca precisa dizer qual usar. Ele anuncia o plano em uma linha, por exemplo:
   > Plano: kraken-dev (site da padaria) → kraken-video (vídeo de lançamento)
3. Cada especialista conduz a ferramenta real (o fluxo do Superpowers, a CLI do HyperFrames, um pipeline do OpenMontage…), pergunta antes de qualquer gasto e confere o resultado antes de dizer que terminou. Um catálogo liga mais de 100 tipos de pedido à skill, ao pipeline ou ao agente exato.

Perguntas rápidas recebem resposta direta; criar qualquer coisa, mesmo pequena, passa pelo `kraken-dev`.

### Os times: um agente por skill

Cada skill tem o seu agente. O orquestrador chama só quem o pedido precisa, na ordem certa: **quem decide vem antes de quem produz**, para nada ser refeito. O mapa completo está em [TIMES.md](../../plugin/skills/kraken/TIMES.md).

| Time | Faz | Agentes |
|---|---|---|
| **Liderança** | PO, PM e Tech Lead: escopo, ordem e qualidade | `po` `pm` `tech-lead` |
| **Design** | Direção de arte, telas, diagramas e um crítico exigente | `ui-ux-pro-max` `taste` `impeccable` `frontend-design` `diagram-design` `archify` |
| **Marketing** | Textos, posts, ganchos e planos de vídeo | `copywriting` `social` `content-strategy` `marketing-psychology` `ad-creative` `video` |
| **Estratégia** | Oferta, preço, plano, lançamento e um conselho simulado | `offers` `pricing` `marketing-plan` `product-marketing` `launch` `marketing-council` |
| **Pesquisa** | Clientes, concorrentes, tendências e posts públicos | `customer-research` `competitor-profiling` `reverse-engineer-marketing` `last30days` `agent-reach` `graphify` |
| **Funil** | Do primeiro contato à venda, e o que medir | `lead-magnets` `cro` `emails` `sales-enablement` `prospecting` `analytics` |

Agente nenhum publica, apaga, gasta ou instala sozinho: ele devolve o trabalho e você decide.

### Agentes de apoio

| Agente | Faz |
|---|---|
| `kraken-pesquisa` | lê um projeto ou a web e traz fatos com fonte |
| `kraken-render` | roda renderizações e pipelines de vídeo longos |
| `kraken-revisor` | revisa o código com olhar novo antes de juntar |
| `kraken-qa-visual` | confere quadros de vídeo e telas procurando defeitos |
| `kraken-redator` | escreve posts e roteiros a partir de um briefing aprovado |

<p align="center"><img src="../../assets/kraken-demo.gif" alt="Kraken demo: a plain request becomes a plan across the right tools" width="100%"></p>

<sub>Made with HyperFrames by Kraken itself — source in <a href="../../docs/demo-video/">docs/demo-video</a>.</sub>

## Instalação

Você precisa de Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 e FFmpeg. O setup confere tudo e diz como instalar o que faltar.

**Windows (PowerShell 7)**

```powershell
git clone --recurse-submodules https://github.com/erickfcorrea/kraken
cd kraken
pwsh -File scripts/setup.ps1
```

**macOS / Linux**

```bash
git clone --recurse-submodules https://github.com/erickfcorrea/kraken
cd kraken
bash scripts/setup.sh
```

Depois, reinicie o Claude Code. Use `--dry-run` (`-DryRun`) para ver cada etapa sem executar, ou `--sem-pesados` (`-SemPesados`) para pular as partes pesadas (OpenMontage e Paperclip). Rodar o setup de novo é seguro: o que já está pronto é pulado.

## Mudando de computador

Clone o repositório, abra o Claude Code dentro dele e diga:

> **"leia NOVO-COMPUTADOR.md e configure tudo"**

O [`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) é escrito para o Claude: ele roda o setup, resolve o que falta (pedindo sua permissão), guarda as chaves de API só em arquivos `.env` locais e testa cada especialista. O [`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) é o guia que o Claude segue em todo projeto.

## Atualizando

```bash
bash scripts/update.sh          # Windows: pwsh -File scripts/update.ps1
```

Baixa a versão mais nova dos projetos e dos plugins. Confira tudo com `scripts/doctor.sh` (ou `doctor.ps1`).

## Créditos e licenças

Os arquivos do próprio Kraken usam a licença MIT. Cada projeto abaixo pertence aos seus autores e mantém a própria licença; o Kraken referencia os maiores como submodule e traz as skills menores com a licença ao lado. Os detalhes, incluindo o aviso sobre a AGPL do OpenMontage, estão em [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

Skills que moram no plugin: [Impeccable](https://github.com/pbakaus/impeccable), [Archify](https://github.com/tt-a1i/archify) and [Graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0); [marketingskills](https://github.com/coreyhaines31/marketingskills), [last30days](https://github.com/mvanhorn/last30days-skill) and [Agent Reach](https://github.com/Panniantong/Agent-Reach) (MIT).

## Segurança

O Kraken nunca guarda chaves de API no repositório. As chaves ficam em arquivos `.env` locais que o git ignora, os scripts nunca as exibem e uma verificação de segredos roda localmente (`scripts/scan-secrets.sh`) e no CI. Achou uma vulnerabilidade? Use o **Private vulnerability reporting**: veja o [SECURITY.md](../../SECURITY.md).

## Aviso

O Kraken é um projeto independente da comunidade, **sem afiliação** com os autores dos projetos acima, com a HeyGen ou com a Anthropic, e sem endosso deles. Algumas ferramentas podem usar APIs pagas: as chaves e os custos são seus, e os agentes do Kraken perguntam antes de gastar. Use o yt-dlp só para conteúdo que você tem direito de baixar.

---

<p align="center"><img src="../../assets/kraken-logo.svg" width="64" alt=""></p>

Contribuições são bem-vindas: leia o [CONTRIBUTING.md](../../CONTRIBUTING.md). Pull requests vão para a branch `homo`.

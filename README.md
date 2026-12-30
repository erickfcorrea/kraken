<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/kraken-banner-dark.svg">
    <img src="assets/kraken-banner-light.svg" alt="Kraken — one plugin, six specialists and a crew of 12" width="100%">
  </picture>
</p>

<p align="center"><b>English</b> | <a href="docs/i18n/README.pt-BR.md">Português (Brasil)</a> | <a href="docs/i18n/README.es.md">Español</a> | <a href="docs/i18n/README.zh-CN.md">简体中文</a> | <a href="docs/i18n/README.ja.md">日本語</a> | <a href="docs/i18n/README.fr.md">Français</a> | <a href="docs/i18n/README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>One Claude Code plugin. Six specialists. A crew of 12 that knows when to act.</b></p>


## What is Kraken

Kraken turns excellent open source projects into **one Claude Code plugin**. You ask in plain words, and a router picks the right specialist: building software, making videos, drawing diagrams, promoting a project, or running a team of AI agents.

The big tools live in `vendor/` as **git submodules**, so you always get the original authors' latest work. Smaller skills are bundled inside the plugin, so one repository is all you need. Each one keeps its own license and credit.

## The tentacles

|  | Specialist | Ask for… | Built on | License |
|---|---|---|---|---|
| <img src="assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | apps, features, bug fixes, tests, reviews | Superpowers | MIT |
| <img src="assets/icons/video.svg" width="28" alt=""> | `kraken-video` | demo videos, explainers, captions, vertical clips | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | architecture, flowcharts, timelines, charts | diagram-design | MIT |
| <img src="assets/icons/design.svg" width="28" alt=""> | `kraken-design` | sites, landing pages, dashboards, visual identity | taste-skill · ui-ux-pro-max · Impeccable | MIT · Apache-2.0 |
| <img src="assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | launch scripts, posts, campaigns, pricing, offers, funnels | the crew + video + diagrams | — |
| <img src="assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | teams of AI agents with goals and budgets | Paperclip | MIT |

## How it works

<p align="center"><img src="assets/architecture.svg" alt="How Kraken routes a request" width="100%"></p>

1. A **SessionStart hook** loads a short orchestration table into every Claude Code session.
2. Claude analyses **every request** and decides which tools it needs: none, one or several. You never have to name the tool. It announces the plan in one line, for example:
   > Plan: kraken-dev (bakery site) → kraken-video (launch video)
3. Each specialist drives the real tool (Superpowers' workflow, the HyperFrames CLI, an OpenMontage pipeline…), asks before anything that costs money, and checks the result before saying it is done. A catalog maps more than 100 kinds of request to the exact skill, pipeline or agent.

Quick questions get a direct answer; building anything, even small, goes through `kraken-dev`.

### The crew: 12 jobs, one Director

You talk only to the Director, which is Claude itself in your chat. It hands each task to the right job, checks what comes back and passes it on: the spy feeds the strategist, the strategist feeds the copywriter, and so on. A small request calls only the jobs it needs; "take care of my marketing" runs the whole line. The work is saved in `.agents/equipe/`, so another chat can pick up where this one stopped. The full map is in [TIMES.md](plugin/skills/kraken/TIMES.md).

| # | Job | Does | Agents |
|---|---|---|---|
| 1 | **Spy** | finds what competitors do badly and what customers ask for and never get | `competitor-profiling` `customer-research` `reverse-engineer-marketing` `last30days` `agent-reach` `pesquisa` |
| 2 | **Strategist** | builds your offer on top of that | `offers` `pricing` `product-marketing` `marketing-plan` `launch` `marketing-psychology` `marketing-council` |
| 3 | **Copywriter** | turns the offer into ads and a script you record on your phone | `copywriting` `ad-creative` `emails` `lead-magnets` `redator` |
| 4 | **Editor** | cuts the mistakes out of your recording | `editor` `video` |
| 5 | **Motion designer** | adds animations and captions | `motion` `render` |
| 6 | **Social media** | plans the whole week | `social` `content-strategy` |
| 7 | **Carousel designer** | delivers the posts as images | `carrossel` `diagram-design` |
| 8 | **Page designer** | builds the site | `frontend-design` `ui-ux-pro-max` `taste` `cro` |
| 9 | **IT** | prepares domain, hosting and payment | `ti` `archify` `graphify` `revisor` |
| 10 | **Ads manager** | prepares the campaign and shows what works and what wastes money | `trafego` `analytics` |
| 11 | **Sales** | writes the answer to every customer | `comercial` `sales-enablement` `prospecting` |
| 12 | **Director** | talks to you, hands out the work, checks quality | `po` `pm` `tech-lead` `impeccable` `qa-visual` |

Nothing goes live without your ok: agents never publish, delete, spend or install anything on their own.

<p align="center"><img src="assets/kraken-demo.gif" alt="Kraken demo: a plain request becomes a plan across the right tools" width="100%"></p>

<sub>Made with HyperFrames by Kraken itself — source in <a href="docs/demo-video/">docs/demo-video</a>.</sub>

## Install

You need Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 and FFmpeg. The setup checks all of them and tells you how to install what is missing.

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

Then restart Claude Code. Add `--dry-run` (`-DryRun`) to see every step without running it, or `--sem-pesados` (`-SemPesados`) to skip the heavy parts (OpenMontage and Paperclip). Running the setup again is safe: finished steps are skipped.

## Moving to a new computer

Clone the repository, open Claude Code inside it and say:

> **"leia NOVO-COMPUTADOR.md e configure tudo"** ("read NOVO-COMPUTADOR.md and set everything up")

[`NOVO-COMPUTADOR.md`](NOVO-COMPUTADOR.md) is written for Claude: it runs the setup, fixes what is missing (asking you first), stores your API keys only in local `.env` files, and tests every specialist. [`GUIA-MESTRE.md`](GUIA-MESTRE.md) is the master guide Claude follows in every project.

## Updating

```bash
bash scripts/update.sh          # Windows: pwsh -File scripts/update.ps1
```

Pulls the newest version of the six projects and of the plugins. Check everything with `scripts/doctor.sh` (or `doctor.ps1`).

## Credits & licenses

Kraken's own files are MIT licensed. Every project below belongs to its authors and keeps its own license; Kraken references the big ones as submodules and bundles the smaller skills with their license files. Details, including the AGPL note for OpenMontage, are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

Bundled skills: [Impeccable](https://github.com/pbakaus/impeccable), [Archify](https://github.com/tt-a1i/archify) and [Graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0); [marketingskills](https://github.com/coreyhaines31/marketingskills), [last30days](https://github.com/mvanhorn/last30days-skill) and [Agent Reach](https://github.com/Panniantong/Agent-Reach) (MIT).

## Security

Kraken never stores API keys in the repository. Keys live in local `.env` files that git ignores, the scripts never print them, and a secret scan runs locally (`scripts/scan-secrets.sh`) and in CI. Found a vulnerability? Please use **Private vulnerability reporting** — see [SECURITY.md](SECURITY.md).

## Disclaimer

Kraken is an independent community project, **not affiliated** with or endorsed by the authors of the projects above, HeyGen, or Anthropic. Some tools can call paid APIs: the keys and the costs are yours, and Kraken's agents ask before spending. Use yt-dlp only for content you have the right to download.

---

<p align="center"><img src="assets/kraken-logo.svg" width="64" alt=""></p>

Contributions are welcome — read [CONTRIBUTING.md](CONTRIBUTING.md). Pull requests go to the `homo` branch.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/kraken-banner-dark.svg">
    <img src="assets/kraken-banner-light.svg" alt="Kraken — one plugin, five specialists" width="100%">
  </picture>
</p>

<p align="center"><b>English</b> | <a href="docs/i18n/README.pt-BR.md">Português (Brasil)</a> | <a href="docs/i18n/README.es.md">Español</a> | <a href="docs/i18n/README.zh-CN.md">简体中文</a> | <a href="docs/i18n/README.ja.md">日本語</a> | <a href="docs/i18n/README.fr.md">Français</a> | <a href="docs/i18n/README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>One Claude Code plugin. Six open source projects. Five specialists that know when to act.</b></p>


## What is Kraken

Kraken turns six excellent open source projects into **one Claude Code plugin**. You ask in plain words, and a router picks the right specialist: building software, making videos, drawing diagrams, promoting a project, or running a team of AI agents.

It does not copy or fork those projects. They live in `vendor/` as **git submodules**, so you always get the original authors' latest work, and each one keeps its own license.

## The tentacles

|  | Specialist | Ask for… | Built on | License |
|---|---|---|---|---|
| <img src="assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | apps, features, bug fixes, tests, reviews | Superpowers | MIT |
| <img src="assets/icons/video.svg" width="28" alt=""> | `kraken-video` | demo videos, explainers, captions, vertical clips | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | architecture, flowcharts, timelines, charts | diagram-design | MIT |
| <img src="assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | launch scripts, posts, campaigns | video + diagrams | — |
| <img src="assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | teams of AI agents with goals and budgets | Paperclip | MIT |

## How it works

<p align="center"><img src="assets/architecture.svg" alt="How Kraken routes a request" width="100%"></p>

1. A **SessionStart hook** loads a short orchestration table into every Claude Code session.
2. Claude analyses **every request** and decides which tools it needs: none, one or several. You never have to name the tool. It announces the plan in one line, for example:
   > Plan: kraken-dev (bakery site) → kraken-video (launch video)
3. Each specialist drives the real tool (Superpowers' workflow, the HyperFrames CLI, an OpenMontage pipeline…), asks before anything that costs money, and checks the result before saying it is done. A catalog maps about 70 kinds of request to the exact skill, pipeline or agent.

Quick questions get a direct answer; building anything, even small, goes through `kraken-dev`.

### Agents that work on their own

| Agent | Does |
|---|---|
| `kraken-pesquisa` | reads a project or the web and brings back facts with sources |
| `kraken-render` | runs long video renders and pipelines |
| `kraken-revisor` | reviews code with fresh eyes before merging |
| `kraken-qa-visual` | checks video frames and screenshots for visual defects |
| `kraken-redator` | writes posts and scripts from an approved brief |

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

Kraken's own files are MIT licensed. Every project below belongs to its authors and keeps its own license; Kraken only references it as a submodule. Details, including the AGPL note for OpenMontage, are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

## Security

Kraken never stores API keys in the repository. Keys live in local `.env` files that git ignores, the scripts never print them, and a secret scan runs locally (`scripts/scan-secrets.sh`) and in CI. Found a vulnerability? Please use **Private vulnerability reporting** — see [SECURITY.md](SECURITY.md).

## Disclaimer

Kraken is an independent community project, **not affiliated** with or endorsed by the authors of the projects above, HeyGen, or Anthropic. Some tools can call paid APIs: the keys and the costs are yours, and Kraken's agents ask before spending. Use yt-dlp only for content you have the right to download.

---

<p align="center"><img src="assets/kraken-logo.svg" width="64" alt=""></p>

Contributions are welcome — read [CONTRIBUTING.md](CONTRIBUTING.md). Pull requests go to the `homo` branch.

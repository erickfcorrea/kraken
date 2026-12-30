<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/kraken-banner-dark.svg">
    <img src="../../assets/kraken-banner-light.svg" alt="Kraken – ein Plugin, sechs Spezialisten und sechs Agententeams" width="100%">
  </picture>
</p>

<p align="center"><a href="../../README.md">English</a> | <a href="README.pt-BR.md">Português (Brasil)</a> | <a href="README.es.md">Español</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a> | <a href="README.fr.md">Français</a> | <b>Deutsch</b></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>Ein Claude-Code-Plugin. Sechs Spezialisten. Sechs Agententeams, die wissen, wann sie handeln.</b></p>

> Übersetzung der englischen README. Bei Abweichungen gilt die [englische Fassung](../../README.md).

## Was ist Kraken

Kraken macht aus hervorragenden Open-Source-Projekten **ein einziges Claude-Code-Plugin**. Du formulierst deinen Wunsch in eigenen Worten, und ein Router wählt den passenden Spezialisten: Software entwickeln, Videos erstellen, Diagramme zeichnen, ein Projekt bewerben oder ein Team aus KI-Agenten steuern.

Die großen Werkzeuge liegen als **git submodules** in `vendor/`, sodass du immer die neueste Arbeit der ursprünglichen Autoren bekommst. Kleinere Skills stecken direkt im Plugin, ein einziges Repository genügt also. Jedes Projekt behält seine Lizenz und Nennung.

## Die Tentakel

|  | Spezialist | Frag nach… | Basiert auf | Lizenz |
|---|---|---|---|---|
| <img src="../../assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | Apps, Features, Bugfixes, Tests, Reviews | Superpowers | MIT |
| <img src="../../assets/icons/video.svg" width="28" alt=""> | `kraken-video` | Demo-Videos, Erklärvideos, Untertitel, Hochformat-Clips | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="../../assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | Architektur, Flussdiagramme, Zeitleisten, Charts | diagram-design | MIT |
| <img src="../../assets/icons/design.svg" width="28" alt=""> | `kraken-design` | Websites, Landingpages, Dashboards, visuelle Identität | taste-skill · ui-ux-pro-max · Impeccable | MIT · Apache-2.0 |
| <img src="../../assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | Launch-Skripte, Posts, Kampagnen, Preise, Angebote, Funnel | vier Agententeams + Video + Diagramme | — |
| <img src="../../assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | KI-Agenten-Teams mit Zielen und Budgets | Paperclip | MIT |

## So funktioniert's

<p align="center"><img src="../../assets/architecture.svg" alt="Wie Kraken eine Anfrage weiterleitet" width="100%"></p>

1. Ein **SessionStart-Hook** lädt in jede Claude-Code-Sitzung eine kurze Orchestrierungstabelle.
2. Claude analysiert **jede Anfrage** und entscheidet, welche Werkzeuge sie braucht: keines, eines oder mehrere. Sie müssen das Werkzeug nie nennen. Der Plan wird in einer Zeile angekündigt, zum Beispiel:
   > Plan: kraken-dev (Bäckerei-Website) → kraken-video (Launch-Video)
3. Jeder Spezialist steuert das echte Werkzeug (den Superpowers-Workflow, die HyperFrames-CLI, eine OpenMontage-Pipeline…), fragt vor allem, was Geld kostet, und prüft das Ergebnis, bevor er „fertig" meldet. Ein Katalog ordnet mehr als 100 Arten von Anfragen der genauen Skill, Pipeline oder dem Agenten zu.

Kurze Fragen werden direkt beantwortet; alles, was gebaut wird, auch Kleines, läuft über `kraken-dev`.

### Die Teams: ein Agent pro Skill

Jeder Skill hat seinen eigenen Agenten. Der Orchestrator ruft nur die auf, die eine Anfrage braucht, in der richtigen Reihenfolge: **wer entscheidet, kommt vor dem, der umsetzt**, damit nichts doppelt gemacht wird. Die ganze Übersicht steht in [TIMES.md](../../plugin/skills/kraken/TIMES.md).

| Team | Aufgabe | Agenten |
|---|---|---|
| **Leitung** | PO, PM und Tech Lead: Umfang, Reihenfolge und Qualität | `po` `pm` `tech-lead` |
| **Design** | Art Direction, Oberflächen, Diagramme und ein strenger Kritiker | `ui-ux-pro-max` `taste` `impeccable` `frontend-design` `diagram-design` `archify` |
| **Marketing** | Texte, Posts, Hooks und Videopläne | `copywriting` `social` `content-strategy` `marketing-psychology` `ad-creative` `video` |
| **Strategie** | Angebot, Preis, Plan, Launch und ein simulierter Beirat | `offers` `pricing` `marketing-plan` `product-marketing` `launch` `marketing-council` |
| **Recherche** | Kunden, Wettbewerber, Trends und öffentliche Posts | `customer-research` `competitor-profiling` `reverse-engineer-marketing` `last30days` `agent-reach` `graphify` |
| **Funnel** | Vom ersten Kontakt bis zum Verkauf, und was zu messen ist | `lead-magnets` `cro` `emails` `sales-enablement` `prospecting` `analytics` |

Kein Agent veröffentlicht, löscht, bezahlt oder installiert etwas von allein: Er gibt die Arbeit zurück, und du entscheidest.

### Agenten, die allein arbeiten

| Agent | Aufgabe |
|---|---|
| `kraken-pesquisa` | liest ein Projekt oder das Web und liefert Fakten mit Quelle |
| `kraken-render` | führt lange Video-Renderings und Pipelines aus |
| `kraken-revisor` | prüft Code mit frischem Blick vor dem Merge |
| `kraken-qa-visual` | prüft Videobilder und Screenshots auf visuelle Fehler |
| `kraken-redator` | schreibt Posts und Skripte nach einem freigegebenen Briefing |

<p align="center"><img src="../../assets/kraken-demo.gif" alt="Kraken demo: a plain request becomes a plan across the right tools" width="100%"></p>

<sub>Made with HyperFrames by Kraken itself — source in <a href="../../docs/demo-video/">docs/demo-video</a>.</sub>

## Installation

Du brauchst Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 und FFmpeg. Das Setup prüft alles und sagt dir, wie du Fehlendes installierst.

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

Starte danach Claude Code neu. Mit `--dry-run` (`-DryRun`) siehst du jeden Schritt, ohne ihn auszuführen; mit `--sem-pesados` (`-SemPesados`) überspringst du die schweren Teile (OpenMontage und Paperclip). Das Setup erneut auszuführen ist sicher: Erledigte Schritte werden übersprungen.

## Umzug auf einen neuen Computer

Klone das Repository, öffne Claude Code darin und sag:

> **"leia NOVO-COMPUTADOR.md e configure tudo"** („lies NOVO-COMPUTADOR.md und richte alles ein“)

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) ist für Claude geschrieben: Es führt das Setup aus, behebt Fehlendes (nachdem es dich gefragt hat), speichert deine API-Schlüssel nur in lokalen `.env`-Dateien und testet jeden Spezialisten. [`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) ist der Leitfaden, dem Claude in jedem Projekt folgt.

## Aktualisieren

```bash
bash scripts/update.sh          # Windows: pwsh -File scripts/update.ps1
```

Holt die neueste Version der sechs Projekte und der Plugins. Prüfe alles mit `scripts/doctor.sh` (oder `doctor.ps1`).

## Credits und Lizenzen

Krakens eigene Dateien stehen unter der MIT-Lizenz. Jedes der folgenden Projekte gehört seinen Autoren und behält seine eigene Lizenz; Kraken bindet die großen als Submodule ein und liefert die kleineren Skills samt Lizenz mit. Details, einschließlich des AGPL-Hinweises zu OpenMontage, findest du in [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

Im Plugin enthaltene Skills: [Impeccable](https://github.com/pbakaus/impeccable), [Archify](https://github.com/tt-a1i/archify) and [Graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0); [marketingskills](https://github.com/coreyhaines31/marketingskills), [last30days](https://github.com/mvanhorn/last30days-skill) and [Agent Reach](https://github.com/Panniantong/Agent-Reach) (MIT).

## Sicherheit

Kraken speichert niemals API-Schlüssel im Repository. Schlüssel liegen in lokalen `.env`-Dateien, die git ignoriert, die Skripte geben sie nie aus, und ein Secret-Scan läuft lokal (`scripts/scan-secrets.sh`) und in der CI. Eine Schwachstelle gefunden? Nutze bitte **Private vulnerability reporting** – siehe [SECURITY.md](../../SECURITY.md).

## Haftungsausschluss

Kraken ist ein unabhängiges Community-Projekt und **nicht verbunden** mit den Autoren der oben genannten Projekte, mit HeyGen oder mit Anthropic, noch von ihnen unterstützt. Einige Werkzeuge können kostenpflichtige APIs aufrufen: Die Schlüssel und Kosten liegen bei dir, und Krakens Agenten fragen, bevor sie Geld ausgeben. Nutze yt-dlp nur für Inhalte, die du herunterladen darfst.

---

<p align="center"><img src="../../assets/kraken-logo.svg" width="64" alt=""></p>

Beiträge sind willkommen – lies [CONTRIBUTING.md](../../CONTRIBUTING.md). Pull Requests gehen an den Branch `homo`.

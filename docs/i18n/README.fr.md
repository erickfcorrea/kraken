<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/kraken-banner-dark.svg">
    <img src="../../assets/kraken-banner-light.svg" alt="Kraken — un plugin, six spécialistes et six équipes d'agents" width="100%">
  </picture>
</p>

<p align="center"><a href="../../README.md">English</a> | <a href="README.pt-BR.md">Português (Brasil)</a> | <a href="README.es.md">Español</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a> | <b>Français</b> | <a href="README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>Un plugin Claude Code. Six spécialistes. Six équipes d'agents qui savent quand agir.</b></p>

> Traduction du README anglais. En cas de différence, la [version anglaise](../../README.md) fait foi.

## Qu'est-ce que Kraken

Kraken réunit d'excellents projets open source dans **un seul plugin Claude Code**. Vous demandez avec vos mots, et un routeur choisit le bon spécialiste : développer un logiciel, créer des vidéos, dessiner des diagrammes, promouvoir un projet ou piloter une équipe d'agents IA.

Les grands outils vivent dans `vendor/` en tant que **git submodules** : vous profitez toujours du travail le plus récent de leurs auteurs. Les skills plus petites sont incluses dans le plugin, un seul dépôt suffit donc. Chacune conserve sa licence et ses crédits.

## Les tentacules

|  | Spécialiste | Demandez-lui… | Repose sur | Licence |
|---|---|---|---|---|
| <img src="../../assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | applications, fonctionnalités, corrections, tests, revues | Superpowers | MIT |
| <img src="../../assets/icons/video.svg" width="28" alt=""> | `kraken-video` | vidéos de démo, explications, sous-titres, formats verticaux | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="../../assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | architecture, organigrammes, chronologies, graphiques | diagram-design | MIT |
| <img src="../../assets/icons/design.svg" width="28" alt=""> | `kraken-design` | sites, landing pages, tableaux de bord, identité visuelle | taste-skill · ui-ux-pro-max · Impeccable | MIT · Apache-2.0 |
| <img src="../../assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | scripts de lancement, posts, campagnes, prix, offres, tunnel de vente | quatre équipes d'agents + vidéo + diagrammes | — |
| <img src="../../assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | équipes d'agents IA avec objectifs et budgets | Paperclip | MIT |

## Comment ça marche

<p align="center"><img src="../../assets/architecture.svg" alt="Comment Kraken oriente une demande" width="100%"></p>

1. Un **hook SessionStart** charge une courte table d'orchestration dans chaque session Claude Code.
2. Claude analyse **chaque demande** et décide des outils nécessaires : aucun, un ou plusieurs. Vous n'avez jamais à nommer l'outil. Il annonce le plan en une ligne, par exemple :
   > Plan : kraken-dev (site de la boulangerie) → kraken-video (vidéo de lancement)
3. Chaque spécialiste pilote le vrai outil (le workflow de Superpowers, la CLI HyperFrames, un pipeline OpenMontage…), demande avant toute dépense et vérifie le résultat avant de dire que c'est fini. Un catalogue relie plus de 100 types de demandes à la skill, au pipeline ou à l'agent exact.

Les questions rapides reçoivent une réponse directe ; créer quoi que ce soit, même petit, passe par `kraken-dev`.

### Les équipes : un agent par skill

Chaque skill a son propre agent. L'orchestrateur n'appelle que ceux dont la demande a besoin, dans le bon ordre : **qui décide passe avant qui produit**, pour ne rien faire deux fois. La carte complète est dans [TIMES.md](../../plugin/skills/kraken/TIMES.md).

| Équipe | Rôle | Agents |
|---|---|---|
| **Direction** | PO, PM et Tech Lead : périmètre, ordre et qualité | `po` `pm` `tech-lead` |
| **Design** | Direction artistique, écrans, diagrammes et un critique exigeant | `ui-ux-pro-max` `taste` `impeccable` `frontend-design` `diagram-design` `archify` |
| **Marketing** | Textes, posts, accroches et plans vidéo | `copywriting` `social` `content-strategy` `marketing-psychology` `ad-creative` `video` |
| **Stratégie** | Offre, prix, plan, lancement et un conseil simulé | `offers` `pricing` `marketing-plan` `product-marketing` `launch` `marketing-council` |
| **Recherche** | Clients, concurrents, tendances et posts publics | `customer-research` `competitor-profiling` `reverse-engineer-marketing` `last30days` `agent-reach` `graphify` |
| **Tunnel** | Du premier contact à la vente, et ce qu'il faut mesurer | `lead-magnets` `cro` `emails` `sales-enablement` `prospecting` `analytics` |

Aucun agent ne publie, ne supprime, ne dépense ni n'installe seul : il rend son travail et vous décidez.

### Agents qui travaillent seuls

| Agent | Rôle |
|---|---|
| `kraken-pesquisa` | lit un projet ou le web et rapporte des faits sourcés |
| `kraken-render` | exécute les longs rendus et pipelines vidéo |
| `kraken-revisor` | relit le code avec un regard neuf avant la fusion |
| `kraken-qa-visual` | vérifie les images de vidéo et les captures à la recherche de défauts |
| `kraken-redator` | rédige posts et scripts à partir d'un brief validé |

<p align="center"><img src="../../assets/kraken-demo.gif" alt="Kraken demo: a plain request becomes a plan across the right tools" width="100%"></p>

<sub>Made with HyperFrames by Kraken itself — source in <a href="../../docs/demo-video/">docs/demo-video</a>.</sub>

## Installation

Il vous faut Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 et FFmpeg. Le setup vérifie tout et vous indique comment installer ce qui manque.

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

Redémarrez ensuite Claude Code. Ajoutez `--dry-run` (`-DryRun`) pour voir chaque étape sans l'exécuter, ou `--sem-pesados` (`-SemPesados`) pour ignorer les parties lourdes (OpenMontage et Paperclip). Relancer le setup est sans risque : les étapes terminées sont ignorées.

## Passer à un nouvel ordinateur

Clonez le dépôt, ouvrez Claude Code à l'intérieur et dites :

> **"leia NOVO-COMPUTADOR.md e configure tudo"** (« lis NOVO-COMPUTADOR.md et configure tout »)

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) est écrit pour Claude : il lance le setup, corrige ce qui manque (en vous demandant d'abord), enregistre vos clés d'API uniquement dans des fichiers `.env` locaux et teste chaque spécialiste. [`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) est le guide de référence que Claude suit dans chaque projet.

## Mettre à jour

```bash
bash scripts/update.sh          # Windows: pwsh -File scripts/update.ps1
```

Récupère la dernière version des six projets et des plugins. Vérifiez tout avec `scripts/doctor.sh` (ou `doctor.ps1`).

## Crédits et licences

Les fichiers propres à Kraken sont sous licence MIT. Chaque projet ci-dessous appartient à ses auteurs et conserve sa propre licence ; Kraken référence les plus grands en tant que submodules et inclut les petites skills avec leur licence. Les détails, dont la note sur l'AGPL d'OpenMontage, se trouvent dans [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

Skills incluses dans le plugin : [Impeccable](https://github.com/pbakaus/impeccable), [Archify](https://github.com/tt-a1i/archify) and [Graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0); [marketingskills](https://github.com/coreyhaines31/marketingskills), [last30days](https://github.com/mvanhorn/last30days-skill) and [Agent Reach](https://github.com/Panniantong/Agent-Reach) (MIT).

## Sécurité

Kraken ne stocke jamais de clés d'API dans le dépôt. Les clés vivent dans des fichiers `.env` locaux ignorés par git, les scripts ne les affichent jamais, et une analyse des secrets tourne en local (`scripts/scan-secrets.sh`) et en CI. Vous avez trouvé une vulnérabilité ? Utilisez **Private vulnerability reporting** — voir [SECURITY.md](../../SECURITY.md).

## Avertissement

Kraken est un projet communautaire indépendant, **non affilié** aux auteurs des projets ci-dessus, à HeyGen ni à Anthropic, et non approuvé par eux. Certains outils peuvent appeler des API payantes : les clés et les coûts sont à votre charge, et les agents de Kraken demandent avant de dépenser. N'utilisez yt-dlp que pour des contenus que vous avez le droit de télécharger.

---

<p align="center"><img src="../../assets/kraken-logo.svg" width="64" alt=""></p>

Les contributions sont les bienvenues — lisez [CONTRIBUTING.md](../../CONTRIBUTING.md). Les pull requests visent la branche `homo`.

# Third-party notices

Kraken's own files are licensed under the MIT License (see [LICENSE](LICENSE)).

Kraken **references** most open source projects as **git submodules** under
`vendor/`. Kraken does not copy, modify or redistribute their source code inside
its own files: a submodule is a pointer to a specific commit of the original
repository, which you download from its original home when you clone with
`--recurse-submodules`. Each project stays under its own license, and its full
license text ships inside its own folder (`vendor/<name>/LICENSE`).

Besides the bundled skills below, the exception is `plugin/hooks/run-hook.cmd`, copied from Superpowers
under the MIT License, with its attribution kept in the file and the full
MIT license text beside it in `plugin/hooks/LICENSE.run-hook.txt`.

The skills below are **copied** into `plugin/skills/`, with their license and notice files in each
folder. The commit is noted at the top of each `SKILL.md`, and `plugin/skills/kraken/EMBUTIDAS.md` lists
every file's origin. Changes made: the frontmatter (`name`, `disable-model-invocation`), links that pointed
outside the skill folder, and the removal of hooks, tests, evaluations and sample media.

| Bundled | Copyright | License | Repository |
|---|---|---|---|
| impeccable | Copyright 2025 Paul Bakaus | Apache-2.0 | https://github.com/pbakaus/impeccable |
| archify, archify-pr | Copyright (c) 2026 tt-a1i (Archify); Copyright (c) 2025 Cocoon AI | Apache-2.0 | https://github.com/tt-a1i/archify |
| graphify | Graphify Labs | Apache-2.0 | https://github.com/Graphify-Labs/graphify |
| 21 marketing skills | Copyright (c) 2025 Corey Haines | MIT | https://github.com/coreyhaines31/marketingskills |
| last30days | Copyright (c) 2026 Matt Van Horn | MIT | https://github.com/mvanhorn/last30days-skill |
| agent-reach | Copyright (c) 2025 Agent Eyes | MIT | https://github.com/Panniantong/Agent-Reach |

| Project | Copyright | License | Repository | License text |
|---|---|---|---|---|
| Superpowers | Copyright (c) 2025 Jesse Vincent | MIT | https://github.com/obra/superpowers | [LICENSE](https://github.com/obra/superpowers/blob/main/LICENSE) |
| HyperFrames | Copyright 2026 HeyGen, Inc. | Apache-2.0 | https://github.com/heygen-com/hyperframes | [LICENSE](https://github.com/heygen-com/hyperframes/blob/main/LICENSE) |
| OpenMontage | OpenMontage contributors | AGPL-3.0 | https://github.com/OpenMontageInc/OpenMontage | [LICENSE](https://github.com/OpenMontageInc/OpenMontage/blob/main/LICENSE) |
| Paperclip | Copyright (c) 2025 Paperclip AI | MIT | https://github.com/paperclipai/paperclip | [LICENSE](https://github.com/paperclipai/paperclip/blob/master/LICENSE) |
| taste-skill | Copyright (c) 2026 Leonxlnx | MIT | https://github.com/Leonxlnx/taste-skill | [LICENSE](https://github.com/Leonxlnx/taste-skill/blob/main/LICENSE) |
| ui-ux-pro-max | Copyright (c) 2024 Next Level Builder | MIT | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | [LICENSE](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/main/LICENSE) |
| awesome-claude-design | Copyright (c) 2026 VoltAgent | MIT | https://github.com/VoltAgent/awesome-claude-design | [LICENSE](https://github.com/VoltAgent/awesome-claude-design/blob/main/LICENSE) |
| design-motion-principles | Copyright (c) 2026 Kyle Zantos | MIT | https://github.com/kylezantos/design-motion-principles | [LICENSE](https://github.com/kylezantos/design-motion-principles/blob/main/LICENSE) |
| design-md-chrome | Copyright (c) 2026 Bergside | MIT | https://github.com/bergside/design-md-chrome | [LICENSE](https://github.com/bergside/design-md-chrome/blob/main/LICENSE) |
| diagram-design | Copyright (c) 2025 Cathryn Lavery | MIT | https://github.com/cathrynlavery/diagram-design | [LICENSE](https://github.com/cathrynlavery/diagram-design/blob/main/LICENSE) |
| yt-dlp | Public domain | Unlicense | https://github.com/yt-dlp/yt-dlp | [LICENSE](https://github.com/yt-dlp/yt-dlp/blob/master/LICENSE) |

## Notes per license

### OpenMontage — AGPL-3.0

OpenMontage is licensed under the GNU Affero General Public License v3.0.
Using OpenMontage as a tool, as Kraken does, does not place Kraken's own files
under the AGPL, because Kraken does not include or modify OpenMontage's code.

If **you** modify OpenMontage and let other people interact with the modified
version over a **network** (for example, as a hosted service), the AGPL requires
you to offer those users the corresponding source code of your modified version.
Read the [full license](https://www.gnu.org/licenses/agpl-3.0.html) before doing so.

### HyperFrames — Apache-2.0

HyperFrames is licensed under the Apache License 2.0. If you redistribute
HyperFrames or a modified version of it, keep its LICENSE file and any NOTICE
file, and mark the files you changed. The submodule keeps the original files
intact. "HyperFrames" and "HeyGen" are trademarks of HeyGen, Inc.; Apache-2.0
does not grant trademark rights. Some HyperFrames features (HeyGen account,
cloud render, paid models) are separate commercial services with their own terms.

### MIT projects — Superpowers, Paperclip, diagram-design

The MIT License allows use, copy, modification and redistribution as long as
the copyright notice and permission notice are kept. Each submodule keeps them.

### yt-dlp — Unlicense

yt-dlp is released into the public domain under the Unlicense. Some of its
optional bundled components have their own licenses, listed in
`vendor/yt-dlp/THIRD_PARTY_LICENSES.txt`.

## Disclaimer

Kraken is an independent community project. It is **not affiliated** with,
endorsed by or sponsored by the authors or companies behind Superpowers,
HyperFrames (HeyGen), OpenMontage, Paperclip, diagram-design or yt-dlp, nor by
Anthropic. Claude and Claude Code are products of Anthropic. All product names,
logos and brands belong to their respective owners and are used here only to
identify the projects.

## Responsible use

- **yt-dlp:** download only content you own, content licensed to you, Creative
  Commons or public-domain content. Respect copyright and each platform's terms
  of service. You are responsible for what you download.
- **Paid services:** OpenMontage, HyperFrames and Paperclip can call paid APIs
  (text-to-speech, image and video generation, avatars, cloud rendering, model
  providers). The API keys are yours and so are the costs. Kraken's agents ask
  before any paid call, but check your providers' billing settings.
- **Generated media:** follow the usage policies of every AI provider you use
  and label synthetic media where the law or the platform requires it.

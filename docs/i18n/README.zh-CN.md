<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/kraken-banner-dark.svg">
    <img src="../../assets/kraken-banner-light.svg" alt="Kraken——一个插件，五位专家" width="100%">
  </picture>
</p>

<p align="center"><a href="../../README.md">English</a> | <a href="README.pt-BR.md">Português (Brasil)</a> | <a href="README.es.md">Español</a> | <b>简体中文</b> | <a href="README.ja.md">日本語</a> | <a href="README.fr.md">Français</a> | <a href="README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>一个 Claude Code 插件，六个开源项目，五位懂得何时出手的专家。</b></p>

> 本文译自英文 README。如有出入，以[英文版](../../README.md)为准。

## Kraken 是什么

Kraken 把六个优秀的开源项目整合成**一个 Claude Code 插件**。你用自然语言提出需求，路由器会挑选合适的专家：开发软件、制作视频、绘制图表、推广项目，或管理一支 AI 智能体团队。

它不会复制或修改这些项目。它们以 **git submodule** 的形式放在 `vendor/` 中，因此你总能获得原作者的最新成果，每个项目也都保留自己的许可证。

## 触手一览

|  | 专家 | 可以请它… | 基于 | 许可证 |
|---|---|---|---|---|
| <img src="../../assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | 应用、新功能、修复缺陷、测试、代码评审 | Superpowers | MIT |
| <img src="../../assets/icons/video.svg" width="28" alt=""> | `kraken-video` | 演示视频、讲解视频、字幕、竖屏短视频 | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="../../assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | 架构图、流程图、时间线、图表 | diagram-design | MIT |
| <img src="../../assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | 发布脚本、社交帖子、推广活动 | 视频 + 图表 | — |
| <img src="../../assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | 带目标和预算的 AI 智能体团队 | Paperclip | MIT |

## 工作原理

<p align="center"><img src="../../assets/architecture.svg" alt="Kraken 如何分派请求" width="100%"></p>

1. **SessionStart 钩子**会在每次 Claude Code 会话开始时加载一张简短的编排表。
2. Claude 会分析**每一个请求**,判断需要哪些工具:不需要、一个或多个。你永远不必指定工具。它会用一行说明计划,例如:
   > 计划: kraken-dev(面包店网站)→ kraken-video(发布视频)
3. 每个专家驱动真实的工具(Superpowers 工作流、HyperFrames CLI、OpenMontage 流水线…),在任何花钱的操作前先询问,并在宣布完成前检查结果。一份目录把约 70 类请求对应到确切的 skill、流水线或智能体。

简单问题直接回答;创建任何东西(哪怕很小)都会经过 `kraken-dev`。

### 独立工作的智能体

| 智能体 | 用途 |
|---|---|
| `kraken-pesquisa` | 阅读项目或网页,带回附有来源的事实 |
| `kraken-render` | 运行耗时的视频渲染和流水线 |
| `kraken-revisor` | 合并前以全新视角审查代码 |
| `kraken-qa-visual` | 检查视频帧和截图中的视觉缺陷 |
| `kraken-redator` | 根据已批准的简报撰写帖子和脚本 |

<p align="center"><img src="../../assets/kraken-demo.gif" alt="Kraken demo: a plain request becomes a plan across the right tools" width="100%"></p>

<sub>Made with HyperFrames by Kraken itself — source in <a href="../../docs/demo-video/">docs/demo-video</a>.</sub>

## 安装

你需要 Git、[Claude Code](https://claude.com/claude-code)、Node.js ≥ 24.11、Python ≥ 3.10 和 FFmpeg。安装脚本会逐一检查，并告诉你如何安装缺少的部分。

**Windows（PowerShell 7）**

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

然后重启 Claude Code。加上 `--dry-run`（`-DryRun`）可以只查看每一步而不执行；加上 `--sem-pesados`（`-SemPesados`）可以跳过较重的部分（OpenMontage 和 Paperclip）。重复运行安装脚本是安全的：已完成的步骤会被跳过。

## 迁移到新电脑

克隆仓库，在其中打开 Claude Code，然后说：

> **"leia NOVO-COMPUTADOR.md e configure tudo"**（“阅读 NOVO-COMPUTADOR.md 并完成全部配置”）

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) 是写给 Claude 的：它会运行安装脚本、（先征得你同意）补齐缺失的部分、只把 API 密钥保存在本地 `.env` 文件中，并测试每位专家。[`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) 是 Claude 在每个项目中遵循的总指南。

## 更新

```bash
bash scripts/update.sh          # Windows: pwsh -File scripts/update.ps1
```

拉取六个项目和各插件的最新版本。用 `scripts/doctor.sh`（或 `doctor.ps1`）检查一切是否就绪。

## 致谢与许可证

Kraken 自身的文件采用 MIT 许可证。下列每个项目都归其作者所有并保留各自的许可证；Kraken 只以 submodule 的方式引用它们。详细信息（包括 OpenMontage 的 AGPL 说明）见 [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md)。

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

## 安全

Kraken 从不在仓库中保存 API 密钥。密钥只存放在被 git 忽略的本地 `.env` 文件中，脚本从不打印密钥，密钥扫描会在本地（`scripts/scan-secrets.sh`）和 CI 中运行。发现漏洞？请使用 **Private vulnerability reporting**，详见 [SECURITY.md](../../SECURITY.md)。

## 免责声明

Kraken 是一个独立的社区项目，与上述项目的作者、HeyGen 或 Anthropic **不存在关联**，也未获得其背书。部分工具可能调用付费 API：密钥和费用由你负责，Kraken 的智能体会在花钱前先询问。请只用 yt-dlp 下载你有权下载的内容。

---

<p align="center"><img src="../../assets/kraken-logo.svg" width="64" alt=""></p>

欢迎贡献——请先阅读 [CONTRIBUTING.md](../../CONTRIBUTING.md)。Pull request 请提交到 `homo` 分支。

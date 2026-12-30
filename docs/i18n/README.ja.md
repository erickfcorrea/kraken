<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/kraken-banner-dark.svg">
    <img src="../../assets/kraken-banner-light.svg" alt="Kraken — ひとつのプラグイン、六人のスペシャリストと12人のチーム" width="100%">
  </picture>
</p>

<p align="center"><a href="../../README.md">English</a> | <a href="README.pt-BR.md">Português (Brasil)</a> | <a href="README.es.md">Español</a> | <a href="README.zh-CN.md">简体中文</a> | <b>日本語</b> | <a href="README.fr.md">Français</a> | <a href="README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>Claude Code のプラグインがひとつ。スペシャリストが六人。動くべき時を知る12人のチーム。</b></p>

> 英語版 README の翻訳です。内容に差異がある場合は[英語版](../../README.md)が優先されます。

## Kraken とは

Kraken は優れたオープンソースプロジェクトを**ひとつの Claude Code プラグイン**にまとめます。普段の言葉で頼むだけで、ルーターが最適なスペシャリストを選びます。ソフトウェア開発、動画制作、図の作成、プロジェクトの宣伝、AI エージェントチームの運営まで対応します。

大きなツールは `vendor/` に **git submodule** として置かれ、常に原作者の最新の成果を使えます。小さなスキルはプラグインに同梱されているので、リポジトリはひとつで足ります。それぞれのライセンスとクレジットは保たれます。

## 触手たち

|  | スペシャリスト | 頼めること | 基盤 | ライセンス |
|---|---|---|---|---|
| <img src="../../assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | アプリ、機能追加、バグ修正、テスト、レビュー | Superpowers | MIT |
| <img src="../../assets/icons/video.svg" width="28" alt=""> | `kraken-video` | デモ動画、解説動画、字幕、縦型クリップ | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="../../assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | アーキテクチャ図、フローチャート、タイムライン、グラフ | diagram-design | MIT |
| <img src="../../assets/icons/design.svg" width="28" alt=""> | `kraken-design` | サイト、ランディングページ、ダッシュボード、ビジュアルアイデンティティ | taste-skill · ui-ux-pro-max · Impeccable | MIT · Apache-2.0 |
| <img src="../../assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | ローンチ用の台本、投稿、キャンペーン、価格、オファー、ファネル | 四つのエージェントチーム + 動画 + 図 | — |
| <img src="../../assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | 目標と予算を持つ AI エージェントチーム | Paperclip | MIT |

## 仕組み

<p align="center"><img src="../../assets/architecture.svg" alt="Kraken が依頼を振り分ける仕組み" width="100%"></p>

1. **SessionStart フック**が、Claude Code の各セッションに短いオーケストレーション表を読み込みます。
2. Claude は**すべての依頼**を分析し、必要なツールを判断します(なし、1つ、または複数)。ツール名を指定する必要はありません。計画を1行で伝えます。例:
   > 計画: kraken-dev(パン屋のサイト)→ kraken-video(ローンチ動画)
3. 各スペシャリストが実際のツール(Superpowers のワークフロー、HyperFrames CLI、OpenMontage のパイプライン…)を動かし、費用がかかる前に確認し、完了を伝える前に結果を検証します。カタログが100種類以上の依頼を、正確なスキル・パイプライン・エージェントに対応づけます。

簡単な質問には直接答え、どんなに小さくても何かを作るときは `kraken-dev` を通ります。

### チーム：12の役割と一人のディレクター

あなたが話す相手はディレクターだけ。ディレクターは、チャットの中の Claude 自身です。仕事を適切な役割に渡し、結果を確認して次へ回します。スパイの調査がストラテジストへ、そのオファーがコピーライターへ、という流れです。小さな依頼なら必要な役割だけ、「マーケティングを任せたい」なら全員が動きます。成果は `.agents/equipe/` に保存され、別のチャットでも続きから再開できます。全体の一覧は [TIMES.md](../../plugin/skills/kraken/TIMES.md) にあります。

| # | 役割 | 仕事 | エージェント |
|---|---|---|---|
| 1 | **スパイ** | 競合の弱点と、顧客が求めても得られていないものを見つける | `competitor-profiling` `customer-research` `reverse-engineer-marketing` `last30days` `agent-reach` `pesquisa` |
| 2 | **ストラテジスト** | それを土台にオファーを組み立てる | `offers` `pricing` `product-marketing` `marketing-plan` `launch` `marketing-psychology` `marketing-council` |
| 3 | **コピーライター** | オファーを広告と、スマホ撮影用の台本にする | `copywriting` `ad-creative` `emails` `lead-magnets` `redator` |
| 4 | **エディター** | 撮影した動画のミスを切る | `editor` `video` |
| 5 | **モーションデザイナー** | アニメーションと字幕を付ける | `motion` `render` |
| 6 | **SNS担当** | 一週間分を計画する | `social` `content-strategy` |
| 7 | **カルーセルデザイナー** | 投稿を画像で仕上げる | `carrossel` `diagram-design` |
| 8 | **ページデザイナー** | サイトを作る | `frontend-design` `ui-ux-pro-max` `taste` `cro` |
| 9 | **IT担当** | ドメイン、ホスティング、決済を準備する | `ti` `archify` `graphify` `revisor` |
| 10 | **広告運用** | キャンペーンを準備し、効果のあるものと損をしているものを示す | `trafego` `analytics` |
| 11 | **営業** | 顧客一人ひとりへの返信を用意する | `comercial` `sales-enablement` `prospecting` |
| 12 | **ディレクター** | あなたと話し、仕事を割り振り、品質を確認する | `po` `pm` `tech-lead` `impeccable` `qa-visual` |

あなたの OK なしには何も公開されません。エージェントが勝手に公開、削除、支払い、インストールをすることはありません。

<p align="center"><img src="../../assets/kraken-demo.gif" alt="Kraken demo: a plain request becomes a plan across the right tools" width="100%"></p>

<sub>Made with HyperFrames by Kraken itself — source in <a href="../../docs/demo-video/">docs/demo-video</a>.</sub>

## インストール

Git、[Claude Code](https://claude.com/claude-code)、Node.js ≥ 24.11、Python ≥ 3.10、FFmpeg が必要です。セットアップがすべてを確認し、足りないもののインストール方法を案内します。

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

その後 Claude Code を再起動してください。`--dry-run`（`-DryRun`）を付けると実行せずに各ステップを確認でき、`--sem-pesados`（`-SemPesados`）を付けると重い部分（OpenMontage と Paperclip）を省略できます。セットアップは何度実行しても安全で、完了済みのステップはスキップされます。

## 新しいコンピューターへの移行

リポジトリをクローンし、その中で Claude Code を開いて、こう伝えてください。

> **"leia NOVO-COMPUTADOR.md e configure tudo"**（「NOVO-COMPUTADOR.md を読んで、すべて設定して」）

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) は Claude 向けに書かれています。セットアップを実行し、足りないものを（事前に確認したうえで）補い、API キーはローカルの `.env` ファイルにだけ保存し、各スペシャリストをテストします。[`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) は Claude がすべてのプロジェクトで従うマスターガイドです。

## アップデート

```bash
bash scripts/update.sh          # Windows: pwsh -File scripts/update.ps1
```

六つのプロジェクトとプラグインの最新版を取得します。`scripts/doctor.sh`（または `doctor.ps1`）ですべてを確認できます。

## クレジットとライセンス

Kraken 自身のファイルは MIT ライセンスです。以下の各プロジェクトはそれぞれの作者に帰属し、独自のライセンスを保ちます。Kraken は大きなものを submodule として参照し、小さなスキルはライセンスとともに同梱します。OpenMontage の AGPL に関する注意を含む詳細は [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md) をご覧ください。

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

プラグインに同梱されたスキル：[Impeccable](https://github.com/pbakaus/impeccable), [Archify](https://github.com/tt-a1i/archify) and [Graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0); [marketingskills](https://github.com/coreyhaines31/marketingskills), [last30days](https://github.com/mvanhorn/last30days-skill) and [Agent Reach](https://github.com/Panniantong/Agent-Reach) (MIT).

## セキュリティ

Kraken はリポジトリに API キーを保存しません。キーは git が無視するローカルの `.env` ファイルにだけ置かれ、スクリプトがキーを表示することはなく、シークレットスキャンがローカル（`scripts/scan-secrets.sh`）と CI で実行されます。脆弱性を見つけた場合は **Private vulnerability reporting** を使ってください。詳しくは [SECURITY.md](../../SECURITY.md) を参照してください。

## 免責事項

Kraken は独立したコミュニティプロジェクトであり、上記プロジェクトの作者、HeyGen、Anthropic とは**提携しておらず**、推奨も受けていません。一部のツールは有料 API を呼び出すことがあります。キーと費用はご自身の負担となり、Kraken のエージェントは支出の前に必ず確認します。yt-dlp はダウンロードする権利のあるコンテンツにだけ使ってください。

---

<p align="center"><img src="../../assets/kraken-logo.svg" width="64" alt=""></p>

コントリビューション歓迎です。[CONTRIBUTING.md](../../CONTRIBUTING.md) をお読みください。Pull request は `homo` ブランチへ送ってください。

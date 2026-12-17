"""Builds README.md and docs/i18n/README.<lang>.md from one template so the
seven languages always share the same structure.
Usage: python tools/build_readmes.py .   (edit the texts here, never the README files)"""
import os, sys

ROOT = sys.argv[1]
LANGS = [('en', 'English'), ('pt-BR', 'Português (Brasil)'), ('es', 'Español'), ('zh-CN', '简体中文'),
         ('ja', '日本語'), ('fr', 'Français'), ('de', 'Deutsch')]

T = {}
T['en'] = dict(
    note='',
    tagline='One Claude Code plugin. Six open source projects. Five specialists that know when to act.',
    h_what='What is Kraken', what='''Kraken turns six excellent open source projects into **one Claude Code plugin**. You ask in plain words, and a router picks the right specialist: building software, making videos, drawing diagrams, promoting a project, or running a team of AI agents.

It does not copy or fork those projects. They live in `vendor/` as **git submodules**, so you always get the original authors' latest work, and each one keeps its own license.''',
    h_tent='The tentacles', col=('', 'Specialist', 'Ask for…', 'Built on', 'License'),
    rows=[('dev', '`kraken-dev`', 'apps, features, bug fixes, tests, reviews', 'Superpowers'),
          ('video', '`kraken-video`', 'demo videos, explainers, captions, vertical clips', 'HyperFrames · OpenMontage · yt-dlp'),
          ('diagram', '`kraken-diagramas`', 'architecture, flowcharts, timelines, charts', 'diagram-design'),
          ('marketing', '`kraken-marketing`', 'launch scripts, posts, campaigns', 'video + diagrams'),
          ('ops', '`kraken-operacoes`', 'teams of AI agents with goals and budgets', 'Paperclip')],
    h_how='How it works', how='''1. A **SessionStart hook** loads a short routing table into every Claude Code session.
2. When your request fits a specialist, Claude invokes the **`kraken` router skill**, which hands the work to that specialist.
3. The specialist drives the real tool (Superpowers' workflow, the HyperFrames CLI, an OpenMontage pipeline…), asks before anything that costs money, and checks the result before saying it is done.

Quick questions and small edits never trigger a specialist.''',
    h_install='Install', install_pre='You need Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 and FFmpeg. The setup checks all of them and tells you how to install what is missing.',
    win='Windows (PowerShell 7)', unix='macOS / Linux',
    install_post='''Then restart Claude Code. Add `--dry-run` (`-DryRun`) to see every step without running it, or `--sem-pesados` (`-SemPesados`) to skip the heavy parts (OpenMontage and Paperclip). Running the setup again is safe: finished steps are skipped.''',
    h_move='Moving to a new computer', move='''Clone the repository, open Claude Code inside it and say:

> **"leia NOVO-COMPUTADOR.md e configure tudo"** ("read NOVO-COMPUTADOR.md and set everything up")

[`NOVO-COMPUTADOR.md`](NOVO-COMPUTADOR.md) is written for Claude: it runs the setup, fixes what is missing (asking you first), stores your API keys only in local `.env` files, and tests every specialist. [`GUIA-MESTRE.md`](GUIA-MESTRE.md) is the master guide Claude follows in every project.''',
    h_update='Updating', update='Pulls the newest version of the six projects and of the plugins. Check everything with `scripts/doctor.sh` (or `doctor.ps1`).',
    h_credits='Credits & licenses', credits='''Kraken's own files are MIT licensed. Every project below belongs to its authors and keeps its own license; Kraken only references it as a submodule. Details, including the AGPL note for OpenMontage, are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).''',
    h_sec='Security', sec='''Kraken never stores API keys in the repository. Keys live in local `.env` files that git ignores, the scripts never print them, and a secret scan runs locally (`scripts/scan-secrets.sh`) and in CI. Found a vulnerability? Please use **Private vulnerability reporting** — see [SECURITY.md](SECURITY.md).''',
    h_disc='Disclaimer', disc='''Kraken is an independent community project, **not affiliated** with or endorsed by the authors of the projects above, HeyGen, or Anthropic. Some tools can call paid APIs: the keys and the costs are yours, and Kraken's agents ask before spending. Use yt-dlp only for content you have the right to download.''',
    contrib='Contributions are welcome — read [CONTRIBUTING.md](CONTRIBUTING.md). Pull requests go to the `homo` branch.',
    alt_banner='Kraken — one plugin, five specialists', alt_arch='How Kraken routes a request',
)
T['pt-BR'] = dict(
    note='> Tradução do README em inglês. Em caso de diferença, vale a [versão em inglês](../../README.md).',
    tagline='Um plugin do Claude Code. Seis projetos open source. Cinco especialistas que sabem a hora de agir.',
    h_what='O que é o Kraken', what='''O Kraken transforma seis ótimos projetos open source em **um único plugin do Claude Code**. Você pede com suas palavras e um roteador escolhe o especialista certo: desenvolver software, fazer vídeos, desenhar diagramas, divulgar um projeto ou comandar um time de agentes de IA.

Ele não copia nem modifica esses projetos. Eles ficam em `vendor/` como **git submodules**: você sempre recebe o trabalho mais recente dos autores originais, e cada um mantém a própria licença.''',
    h_tent='Os tentáculos', col=('', 'Especialista', 'Peça…', 'Usa', 'Licença'),
    rows=[('dev', '`kraken-dev`', 'apps, funcionalidades, correções, testes, revisões', 'Superpowers'),
          ('video', '`kraken-video`', 'vídeos de demo, explicativos, legendas, vídeos verticais', 'HyperFrames · OpenMontage · yt-dlp'),
          ('diagram', '`kraken-diagramas`', 'arquitetura, fluxogramas, timelines, gráficos', 'diagram-design'),
          ('marketing', '`kraken-marketing`', 'roteiros de lançamento, posts, campanhas', 'vídeo + diagramas'),
          ('ops', '`kraken-operacoes`', 'times de agentes de IA com metas e orçamento', 'Paperclip')],
    h_how='Como funciona', how='''1. Um **hook de SessionStart** carrega uma tabela curta de roteamento em toda sessão do Claude Code.
2. Quando o pedido combina com um especialista, o Claude invoca a **skill roteadora `kraken`**, que entrega o trabalho a ele.
3. O especialista conduz a ferramenta real (o fluxo do Superpowers, a CLI do HyperFrames, um pipeline do OpenMontage…), pergunta antes de qualquer gasto e confere o resultado antes de dizer que terminou.

Perguntas rápidas e edições pequenas nunca acionam um especialista.''',
    h_install='Instalação', install_pre='Você precisa de Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 e FFmpeg. O setup confere tudo e diz como instalar o que faltar.',
    win='Windows (PowerShell 7)', unix='macOS / Linux',
    install_post='''Depois, reinicie o Claude Code. Use `--dry-run` (`-DryRun`) para ver cada etapa sem executar, ou `--sem-pesados` (`-SemPesados`) para pular as partes pesadas (OpenMontage e Paperclip). Rodar o setup de novo é seguro: o que já está pronto é pulado.''',
    h_move='Mudando de computador', move='''Clone o repositório, abra o Claude Code dentro dele e diga:

> **"leia NOVO-COMPUTADOR.md e configure tudo"**

O [`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) é escrito para o Claude: ele roda o setup, resolve o que falta (pedindo sua permissão), guarda as chaves de API só em arquivos `.env` locais e testa cada especialista. O [`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) é o guia que o Claude segue em todo projeto.''',
    h_update='Atualizando', update='Baixa a versão mais nova dos seis projetos e dos plugins. Confira tudo com `scripts/doctor.sh` (ou `doctor.ps1`).',
    h_credits='Créditos e licenças', credits='''Os arquivos do próprio Kraken usam a licença MIT. Cada projeto abaixo pertence aos seus autores e mantém a própria licença; o Kraken só o referencia como submodule. Os detalhes, incluindo o aviso sobre a AGPL do OpenMontage, estão em [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).''',
    h_sec='Segurança', sec='''O Kraken nunca guarda chaves de API no repositório. As chaves ficam em arquivos `.env` locais que o git ignora, os scripts nunca as exibem e uma verificação de segredos roda localmente (`scripts/scan-secrets.sh`) e no CI. Achou uma vulnerabilidade? Use o **Private vulnerability reporting**: veja o [SECURITY.md](../../SECURITY.md).''',
    h_disc='Aviso', disc='''O Kraken é um projeto independente da comunidade, **sem afiliação** com os autores dos projetos acima, com a HeyGen ou com a Anthropic, e sem endosso deles. Algumas ferramentas podem usar APIs pagas: as chaves e os custos são seus, e os agentes do Kraken perguntam antes de gastar. Use o yt-dlp só para conteúdo que você tem direito de baixar.''',
    contrib='Contribuições são bem-vindas: leia o [CONTRIBUTING.md](../../CONTRIBUTING.md). Pull requests vão para a branch `homo`.',
    alt_banner='Kraken — um plugin, cinco especialistas', alt_arch='Como o Kraken direciona um pedido',
)
T['es'] = dict(
    note='> Traducción del README en inglés. Si hay diferencias, vale la [versión en inglés](../../README.md).',
    tagline='Un plugin de Claude Code. Seis proyectos de código abierto. Cinco especialistas que saben cuándo actuar.',
    h_what='Qué es Kraken', what='''Kraken convierte seis excelentes proyectos de código abierto en **un solo plugin de Claude Code**. Pides con tus palabras y un enrutador elige al especialista correcto: desarrollar software, hacer videos, dibujar diagramas, promocionar un proyecto o dirigir un equipo de agentes de IA.

No copia ni modifica esos proyectos. Viven en `vendor/` como **git submodules**: siempre recibes el trabajo más reciente de sus autores, y cada uno conserva su propia licencia.''',
    h_tent='Los tentáculos', col=('', 'Especialista', 'Pide…', 'Usa', 'Licencia'),
    rows=[('dev', '`kraken-dev`', 'apps, funciones, correcciones, pruebas, revisiones', 'Superpowers'),
          ('video', '`kraken-video`', 'videos demo, explicativos, subtítulos, clips verticales', 'HyperFrames · OpenMontage · yt-dlp'),
          ('diagram', '`kraken-diagramas`', 'arquitectura, diagramas de flujo, líneas de tiempo, gráficos', 'diagram-design'),
          ('marketing', '`kraken-marketing`', 'guiones de lanzamiento, posts, campañas', 'video + diagramas'),
          ('ops', '`kraken-operacoes`', 'equipos de agentes de IA con metas y presupuesto', 'Paperclip')],
    h_how='Cómo funciona', how='''1. Un **hook de SessionStart** carga una breve tabla de enrutamiento en cada sesión de Claude Code.
2. Cuando tu pedido encaja con un especialista, Claude invoca la **skill enrutadora `kraken`**, que le pasa el trabajo.
3. El especialista maneja la herramienta real (el flujo de Superpowers, la CLI de HyperFrames, un pipeline de OpenMontage…), pregunta antes de cualquier gasto y revisa el resultado antes de decir que terminó.

Las preguntas rápidas y las ediciones pequeñas nunca activan un especialista.''',
    h_install='Instalación', install_pre='Necesitas Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 y FFmpeg. El setup lo comprueba todo y te dice cómo instalar lo que falte.',
    win='Windows (PowerShell 7)', unix='macOS / Linux',
    install_post='''Luego reinicia Claude Code. Usa `--dry-run` (`-DryRun`) para ver cada paso sin ejecutarlo, o `--sem-pesados` (`-SemPesados`) para omitir las partes pesadas (OpenMontage y Paperclip). Volver a ejecutar el setup es seguro: los pasos terminados se omiten.''',
    h_move='Cambiar de computadora', move='''Clona el repositorio, abre Claude Code dentro de él y di:

> **"leia NOVO-COMPUTADOR.md e configure tudo"** ("lee NOVO-COMPUTADOR.md y configura todo")

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) está escrito para Claude: ejecuta el setup, resuelve lo que falte (preguntándote antes), guarda tus claves de API solo en archivos `.env` locales y prueba cada especialista. [`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) es la guía maestra que Claude sigue en cada proyecto.''',
    h_update='Actualizar', update='Descarga la versión más reciente de los seis proyectos y de los plugins. Comprueba todo con `scripts/doctor.sh` (o `doctor.ps1`).',
    h_credits='Créditos y licencias', credits='''Los archivos propios de Kraken usan la licencia MIT. Cada proyecto de abajo pertenece a sus autores y conserva su propia licencia; Kraken solo lo referencia como submodule. Los detalles, incluida la nota sobre la AGPL de OpenMontage, están en [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).''',
    h_sec='Seguridad', sec='''Kraken nunca guarda claves de API en el repositorio. Las claves viven en archivos `.env` locales que git ignora, los scripts nunca las muestran y un escaneo de secretos se ejecuta en local (`scripts/scan-secrets.sh`) y en CI. ¿Encontraste una vulnerabilidad? Usa **Private vulnerability reporting**: consulta [SECURITY.md](../../SECURITY.md).''',
    h_disc='Aviso legal', disc='''Kraken es un proyecto comunitario independiente, **sin afiliación** con los autores de los proyectos anteriores, HeyGen ni Anthropic, y sin su respaldo. Algunas herramientas pueden usar APIs de pago: las claves y los costos son tuyos, y los agentes de Kraken preguntan antes de gastar. Usa yt-dlp solo para contenido que tengas derecho a descargar.''',
    contrib='Las contribuciones son bienvenidas: lee [CONTRIBUTING.md](../../CONTRIBUTING.md). Los pull requests van a la rama `homo`.',
    alt_banner='Kraken — un plugin, cinco especialistas', alt_arch='Cómo Kraken enruta un pedido',
)
T['zh-CN'] = dict(
    note='> 本文译自英文 README。如有出入，以[英文版](../../README.md)为准。',
    tagline='一个 Claude Code 插件，六个开源项目，五位懂得何时出手的专家。',
    h_what='Kraken 是什么', what='''Kraken 把六个优秀的开源项目整合成**一个 Claude Code 插件**。你用自然语言提出需求，路由器会挑选合适的专家：开发软件、制作视频、绘制图表、推广项目，或管理一支 AI 智能体团队。

它不会复制或修改这些项目。它们以 **git submodule** 的形式放在 `vendor/` 中，因此你总能获得原作者的最新成果，每个项目也都保留自己的许可证。''',
    h_tent='触手一览', col=('', '专家', '可以请它…', '基于', '许可证'),
    rows=[('dev', '`kraken-dev`', '应用、新功能、修复缺陷、测试、代码评审', 'Superpowers'),
          ('video', '`kraken-video`', '演示视频、讲解视频、字幕、竖屏短视频', 'HyperFrames · OpenMontage · yt-dlp'),
          ('diagram', '`kraken-diagramas`', '架构图、流程图、时间线、图表', 'diagram-design'),
          ('marketing', '`kraken-marketing`', '发布脚本、社交帖子、推广活动', '视频 + 图表'),
          ('ops', '`kraken-operacoes`', '带目标和预算的 AI 智能体团队', 'Paperclip')],
    h_how='工作原理', how='''1. **SessionStart 钩子**会在每次 Claude Code 会话开始时加载一张简短的路由表。
2. 当你的请求适合某位专家时，Claude 会调用 **`kraken` 路由技能**，把工作交给这位专家。
3. 专家驱动真正的工具（Superpowers 工作流、HyperFrames CLI、OpenMontage 流水线……），在任何花钱的操作前先征求同意，并在宣布完成前检查结果。

简单的提问和小改动不会触发专家。''',
    h_install='安装', install_pre='你需要 Git、[Claude Code](https://claude.com/claude-code)、Node.js ≥ 24.11、Python ≥ 3.10 和 FFmpeg。安装脚本会逐一检查，并告诉你如何安装缺少的部分。',
    win='Windows（PowerShell 7）', unix='macOS / Linux',
    install_post='''然后重启 Claude Code。加上 `--dry-run`（`-DryRun`）可以只查看每一步而不执行；加上 `--sem-pesados`（`-SemPesados`）可以跳过较重的部分（OpenMontage 和 Paperclip）。重复运行安装脚本是安全的：已完成的步骤会被跳过。''',
    h_move='迁移到新电脑', move='''克隆仓库，在其中打开 Claude Code，然后说：

> **"leia NOVO-COMPUTADOR.md e configure tudo"**（“阅读 NOVO-COMPUTADOR.md 并完成全部配置”）

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) 是写给 Claude 的：它会运行安装脚本、（先征得你同意）补齐缺失的部分、只把 API 密钥保存在本地 `.env` 文件中，并测试每位专家。[`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) 是 Claude 在每个项目中遵循的总指南。''',
    h_update='更新', update='拉取六个项目和各插件的最新版本。用 `scripts/doctor.sh`（或 `doctor.ps1`）检查一切是否就绪。',
    h_credits='致谢与许可证', credits='''Kraken 自身的文件采用 MIT 许可证。下列每个项目都归其作者所有并保留各自的许可证；Kraken 只以 submodule 的方式引用它们。详细信息（包括 OpenMontage 的 AGPL 说明）见 [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md)。''',
    h_sec='安全', sec='''Kraken 从不在仓库中保存 API 密钥。密钥只存放在被 git 忽略的本地 `.env` 文件中，脚本从不打印密钥，密钥扫描会在本地（`scripts/scan-secrets.sh`）和 CI 中运行。发现漏洞？请使用 **Private vulnerability reporting**，详见 [SECURITY.md](../../SECURITY.md)。''',
    h_disc='免责声明', disc='''Kraken 是一个独立的社区项目，与上述项目的作者、HeyGen 或 Anthropic **不存在关联**，也未获得其背书。部分工具可能调用付费 API：密钥和费用由你负责，Kraken 的智能体会在花钱前先询问。请只用 yt-dlp 下载你有权下载的内容。''',
    contrib='欢迎贡献——请先阅读 [CONTRIBUTING.md](../../CONTRIBUTING.md)。Pull request 请提交到 `homo` 分支。',
    alt_banner='Kraken——一个插件，五位专家', alt_arch='Kraken 如何分派请求',
)
T['ja'] = dict(
    note='> 英語版 README の翻訳です。内容に差異がある場合は[英語版](../../README.md)が優先されます。',
    tagline='Claude Code のプラグインがひとつ。オープンソースプロジェクトが六つ。動くべき時を知る五人のスペシャリスト。',
    h_what='Kraken とは', what='''Kraken は六つの優れたオープンソースプロジェクトを**ひとつの Claude Code プラグイン**にまとめます。普段の言葉で頼むだけで、ルーターが最適なスペシャリストを選びます。ソフトウェア開発、動画制作、図の作成、プロジェクトの宣伝、AI エージェントチームの運営まで対応します。

これらのプロジェクトをコピーしたり改変したりはしません。`vendor/` に **git submodule** として置かれるので、常に原作者の最新の成果を使え、各プロジェクトはそれぞれのライセンスを保ちます。''',
    h_tent='触手たち', col=('', 'スペシャリスト', '頼めること', '基盤', 'ライセンス'),
    rows=[('dev', '`kraken-dev`', 'アプリ、機能追加、バグ修正、テスト、レビュー', 'Superpowers'),
          ('video', '`kraken-video`', 'デモ動画、解説動画、字幕、縦型クリップ', 'HyperFrames · OpenMontage · yt-dlp'),
          ('diagram', '`kraken-diagramas`', 'アーキテクチャ図、フローチャート、タイムライン、グラフ', 'diagram-design'),
          ('marketing', '`kraken-marketing`', 'ローンチ用の台本、投稿、キャンペーン', '動画 + 図'),
          ('ops', '`kraken-operacoes`', '目標と予算を持つ AI エージェントチーム', 'Paperclip')],
    h_how='仕組み', how='''1. **SessionStart フック**が、Claude Code の各セッションに短いルーティング表を読み込みます。
2. 依頼がいずれかのスペシャリストに合うと、Claude は **`kraken` ルーター スキル**を呼び出し、そのスペシャリストに仕事を渡します。
3. スペシャリストは実際のツール（Superpowers のワークフロー、HyperFrames CLI、OpenMontage のパイプラインなど）を動かし、費用がかかる操作の前には必ず確認し、完了を告げる前に結果を検証します。

ちょっとした質問や小さな修正ではスペシャリストは起動しません。''',
    h_install='インストール', install_pre='Git、[Claude Code](https://claude.com/claude-code)、Node.js ≥ 24.11、Python ≥ 3.10、FFmpeg が必要です。セットアップがすべてを確認し、足りないもののインストール方法を案内します。',
    win='Windows（PowerShell 7）', unix='macOS / Linux',
    install_post='''その後 Claude Code を再起動してください。`--dry-run`（`-DryRun`）を付けると実行せずに各ステップを確認でき、`--sem-pesados`（`-SemPesados`）を付けると重い部分（OpenMontage と Paperclip）を省略できます。セットアップは何度実行しても安全で、完了済みのステップはスキップされます。''',
    h_move='新しいコンピューターへの移行', move='''リポジトリをクローンし、その中で Claude Code を開いて、こう伝えてください。

> **"leia NOVO-COMPUTADOR.md e configure tudo"**（「NOVO-COMPUTADOR.md を読んで、すべて設定して」）

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) は Claude 向けに書かれています。セットアップを実行し、足りないものを（事前に確認したうえで）補い、API キーはローカルの `.env` ファイルにだけ保存し、各スペシャリストをテストします。[`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) は Claude がすべてのプロジェクトで従うマスターガイドです。''',
    h_update='アップデート', update='六つのプロジェクトとプラグインの最新版を取得します。`scripts/doctor.sh`（または `doctor.ps1`）ですべてを確認できます。',
    h_credits='クレジットとライセンス', credits='''Kraken 自身のファイルは MIT ライセンスです。以下の各プロジェクトはそれぞれの作者に帰属し、独自のライセンスを保ちます。Kraken は submodule として参照するだけです。OpenMontage の AGPL に関する注意を含む詳細は [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md) をご覧ください。''',
    h_sec='セキュリティ', sec='''Kraken はリポジトリに API キーを保存しません。キーは git が無視するローカルの `.env` ファイルにだけ置かれ、スクリプトがキーを表示することはなく、シークレットスキャンがローカル（`scripts/scan-secrets.sh`）と CI で実行されます。脆弱性を見つけた場合は **Private vulnerability reporting** を使ってください。詳しくは [SECURITY.md](../../SECURITY.md) を参照してください。''',
    h_disc='免責事項', disc='''Kraken は独立したコミュニティプロジェクトであり、上記プロジェクトの作者、HeyGen、Anthropic とは**提携しておらず**、推奨も受けていません。一部のツールは有料 API を呼び出すことがあります。キーと費用はご自身の負担となり、Kraken のエージェントは支出の前に必ず確認します。yt-dlp はダウンロードする権利のあるコンテンツにだけ使ってください。''',
    contrib='コントリビューション歓迎です。[CONTRIBUTING.md](../../CONTRIBUTING.md) をお読みください。Pull request は `homo` ブランチへ送ってください。',
    alt_banner='Kraken — ひとつのプラグイン、五人のスペシャリスト', alt_arch='Kraken が依頼を振り分ける仕組み',
)
T['fr'] = dict(
    note='> Traduction du README anglais. En cas de différence, la [version anglaise](../../README.md) fait foi.',
    tagline='Un plugin Claude Code. Six projets open source. Cinq spécialistes qui savent quand agir.',
    h_what="Qu'est-ce que Kraken", what='''Kraken réunit six excellents projets open source dans **un seul plugin Claude Code**. Vous demandez avec vos mots, et un routeur choisit le bon spécialiste : développer un logiciel, créer des vidéos, dessiner des diagrammes, promouvoir un projet ou piloter une équipe d'agents IA.

Il ne copie ni ne modifie ces projets. Ils vivent dans `vendor/` en tant que **git submodules** : vous profitez toujours du travail le plus récent de leurs auteurs, et chacun conserve sa propre licence.''',
    h_tent='Les tentacules', col=('', 'Spécialiste', 'Demandez-lui…', 'Repose sur', 'Licence'),
    rows=[('dev', '`kraken-dev`', 'applications, fonctionnalités, corrections, tests, revues', 'Superpowers'),
          ('video', '`kraken-video`', 'vidéos de démo, explications, sous-titres, formats verticaux', 'HyperFrames · OpenMontage · yt-dlp'),
          ('diagram', '`kraken-diagramas`', 'architecture, organigrammes, chronologies, graphiques', 'diagram-design'),
          ('marketing', '`kraken-marketing`', 'scripts de lancement, posts, campagnes', 'vidéo + diagrammes'),
          ('ops', '`kraken-operacoes`', "équipes d'agents IA avec objectifs et budgets", 'Paperclip')],
    h_how='Comment ça marche', how='''1. Un **hook SessionStart** charge une courte table de routage dans chaque session Claude Code.
2. Quand votre demande correspond à un spécialiste, Claude invoque la **skill de routage `kraken`**, qui lui confie le travail.
3. Le spécialiste pilote le véritable outil (le workflow Superpowers, la CLI HyperFrames, un pipeline OpenMontage…), demande avant toute dépense et vérifie le résultat avant d'annoncer que c'est terminé.

Les questions rapides et les petites modifications ne déclenchent jamais de spécialiste.''',
    h_install='Installation', install_pre="Il vous faut Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 et FFmpeg. Le setup vérifie tout et vous indique comment installer ce qui manque.",
    win='Windows (PowerShell 7)', unix='macOS / Linux',
    install_post='''Redémarrez ensuite Claude Code. Ajoutez `--dry-run` (`-DryRun`) pour voir chaque étape sans l'exécuter, ou `--sem-pesados` (`-SemPesados`) pour ignorer les parties lourdes (OpenMontage et Paperclip). Relancer le setup est sans risque : les étapes terminées sont ignorées.''',
    h_move='Passer à un nouvel ordinateur', move='''Clonez le dépôt, ouvrez Claude Code à l'intérieur et dites :

> **"leia NOVO-COMPUTADOR.md e configure tudo"** (« lis NOVO-COMPUTADOR.md et configure tout »)

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) est écrit pour Claude : il lance le setup, corrige ce qui manque (en vous demandant d'abord), enregistre vos clés d'API uniquement dans des fichiers `.env` locaux et teste chaque spécialiste. [`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) est le guide de référence que Claude suit dans chaque projet.''',
    h_update='Mettre à jour', update='Récupère la dernière version des six projets et des plugins. Vérifiez tout avec `scripts/doctor.sh` (ou `doctor.ps1`).',
    h_credits='Crédits et licences', credits='''Les fichiers propres à Kraken sont sous licence MIT. Chaque projet ci-dessous appartient à ses auteurs et conserve sa propre licence ; Kraken ne fait que le référencer en tant que submodule. Les détails, dont la note sur l'AGPL d'OpenMontage, se trouvent dans [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).''',
    h_sec='Sécurité', sec='''Kraken ne stocke jamais de clés d'API dans le dépôt. Les clés vivent dans des fichiers `.env` locaux ignorés par git, les scripts ne les affichent jamais, et une analyse des secrets tourne en local (`scripts/scan-secrets.sh`) et en CI. Vous avez trouvé une vulnérabilité ? Utilisez **Private vulnerability reporting** — voir [SECURITY.md](../../SECURITY.md).''',
    h_disc='Avertissement', disc='''Kraken est un projet communautaire indépendant, **non affilié** aux auteurs des projets ci-dessus, à HeyGen ni à Anthropic, et non approuvé par eux. Certains outils peuvent appeler des API payantes : les clés et les coûts sont à votre charge, et les agents de Kraken demandent avant de dépenser. N'utilisez yt-dlp que pour des contenus que vous avez le droit de télécharger.''',
    contrib='Les contributions sont les bienvenues — lisez [CONTRIBUTING.md](../../CONTRIBUTING.md). Les pull requests visent la branche `homo`.',
    alt_banner='Kraken — un plugin, cinq spécialistes', alt_arch='Comment Kraken oriente une demande',
)
T['de'] = dict(
    note='> Übersetzung der englischen README. Bei Abweichungen gilt die [englische Fassung](../../README.md).',
    tagline='Ein Claude-Code-Plugin. Sechs Open-Source-Projekte. Fünf Spezialisten, die wissen, wann sie handeln.',
    h_what='Was ist Kraken', what='''Kraken macht aus sechs hervorragenden Open-Source-Projekten **ein einziges Claude-Code-Plugin**. Du formulierst deinen Wunsch in eigenen Worten, und ein Router wählt den passenden Spezialisten: Software entwickeln, Videos erstellen, Diagramme zeichnen, ein Projekt bewerben oder ein Team aus KI-Agenten steuern.

Die Projekte werden weder kopiert noch verändert. Sie liegen als **git submodules** in `vendor/`, sodass du immer die neueste Arbeit der ursprünglichen Autoren bekommst und jedes Projekt seine eigene Lizenz behält.''',
    h_tent='Die Tentakel', col=('', 'Spezialist', 'Frag nach…', 'Basiert auf', 'Lizenz'),
    rows=[('dev', '`kraken-dev`', 'Apps, Features, Bugfixes, Tests, Reviews', 'Superpowers'),
          ('video', '`kraken-video`', 'Demo-Videos, Erklärvideos, Untertitel, Hochformat-Clips', 'HyperFrames · OpenMontage · yt-dlp'),
          ('diagram', '`kraken-diagramas`', 'Architektur, Flussdiagramme, Zeitleisten, Charts', 'diagram-design'),
          ('marketing', '`kraken-marketing`', 'Launch-Skripte, Posts, Kampagnen', 'Video + Diagramme'),
          ('ops', '`kraken-operacoes`', 'KI-Agenten-Teams mit Zielen und Budgets', 'Paperclip')],
    h_how="So funktioniert's", how='''1. Ein **SessionStart-Hook** lädt in jede Claude-Code-Sitzung eine kurze Routing-Tabelle.
2. Passt deine Anfrage zu einem Spezialisten, ruft Claude die **Router-Skill `kraken`** auf, die die Arbeit an ihn übergibt.
3. Der Spezialist steuert das eigentliche Werkzeug (den Superpowers-Workflow, die HyperFrames-CLI, eine OpenMontage-Pipeline …), fragt vor allem, was Geld kostet, und prüft das Ergebnis, bevor er „fertig“ meldet.

Kurze Fragen und kleine Änderungen lösen nie einen Spezialisten aus.''',
    h_install='Installation', install_pre='Du brauchst Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 und FFmpeg. Das Setup prüft alles und sagt dir, wie du Fehlendes installierst.',
    win='Windows (PowerShell 7)', unix='macOS / Linux',
    install_post='''Starte danach Claude Code neu. Mit `--dry-run` (`-DryRun`) siehst du jeden Schritt, ohne ihn auszuführen; mit `--sem-pesados` (`-SemPesados`) überspringst du die schweren Teile (OpenMontage und Paperclip). Das Setup erneut auszuführen ist sicher: Erledigte Schritte werden übersprungen.''',
    h_move='Umzug auf einen neuen Computer', move='''Klone das Repository, öffne Claude Code darin und sag:

> **"leia NOVO-COMPUTADOR.md e configure tudo"** („lies NOVO-COMPUTADOR.md und richte alles ein“)

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) ist für Claude geschrieben: Es führt das Setup aus, behebt Fehlendes (nachdem es dich gefragt hat), speichert deine API-Schlüssel nur in lokalen `.env`-Dateien und testet jeden Spezialisten. [`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) ist der Leitfaden, dem Claude in jedem Projekt folgt.''',
    h_update='Aktualisieren', update='Holt die neueste Version der sechs Projekte und der Plugins. Prüfe alles mit `scripts/doctor.sh` (oder `doctor.ps1`).',
    h_credits='Credits und Lizenzen', credits='''Krakens eigene Dateien stehen unter der MIT-Lizenz. Jedes der folgenden Projekte gehört seinen Autoren und behält seine eigene Lizenz; Kraken referenziert es nur als Submodule. Details, einschließlich des AGPL-Hinweises zu OpenMontage, findest du in [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).''',
    h_sec='Sicherheit', sec='''Kraken speichert niemals API-Schlüssel im Repository. Schlüssel liegen in lokalen `.env`-Dateien, die git ignoriert, die Skripte geben sie nie aus, und ein Secret-Scan läuft lokal (`scripts/scan-secrets.sh`) und in der CI. Eine Schwachstelle gefunden? Nutze bitte **Private vulnerability reporting** – siehe [SECURITY.md](../../SECURITY.md).''',
    h_disc='Haftungsausschluss', disc='''Kraken ist ein unabhängiges Community-Projekt und **nicht verbunden** mit den Autoren der oben genannten Projekte, mit HeyGen oder mit Anthropic, noch von ihnen unterstützt. Einige Werkzeuge können kostenpflichtige APIs aufrufen: Die Schlüssel und Kosten liegen bei dir, und Krakens Agenten fragen, bevor sie Geld ausgeben. Nutze yt-dlp nur für Inhalte, die du herunterladen darfst.''',
    contrib='Beiträge sind willkommen – lies [CONTRIBUTING.md](../../CONTRIBUTING.md). Pull Requests gehen an den Branch `homo`.',
    alt_banner='Kraken – ein Plugin, fünf Spezialisten', alt_arch='Wie Kraken eine Anfrage weiterleitet',
)

PROJECTS = [('Superpowers', 'https://github.com/obra/superpowers', 'MIT'),
            ('HyperFrames', 'https://github.com/heygen-com/hyperframes', 'Apache-2.0'),
            ('OpenMontage', 'https://github.com/OpenMontageInc/OpenMontage', 'AGPL-3.0'),
            ('Paperclip', 'https://github.com/paperclipai/paperclip', 'MIT'),
            ('diagram-design', 'https://github.com/cathrynlavery/diagram-design', 'MIT'),
            ('yt-dlp', 'https://github.com/yt-dlp/yt-dlp', 'Unlicense')]
LIC = {'Superpowers': 'MIT', 'HyperFrames · OpenMontage · yt-dlp': 'Apache-2.0 · AGPL-3.0 · Unlicense',
       'diagram-design': 'MIT', 'Paperclip': 'MIT'}


KRAKEN_HOW = {'en': ("1. A **SessionStart hook** loads a short orchestration table into every Claude Code session.\n2. Claude analyses **every request** and decides which tools it needs: none, one or several. You never have to name the tool. It announces the plan in one line, for example:\n   > Plan: kraken-dev (bakery site) → kraken-video (launch video)\n3. Each specialist drives the real tool (Superpowers' workflow, the HyperFrames CLI, an OpenMontage pipeline…), asks before anything that costs money, and checks the result before saying it is done. A catalog maps about 70 kinds of request to the exact skill, pipeline or agent.\n\nQuick questions get a direct answer; building anything, even small, goes through `kraken-dev`.", 'Agents that work on their own', 'Agent', 'Does', ['reads a project or the web and brings back facts with sources', 'runs long video renders and pipelines', 'reviews code with fresh eyes before merging', 'checks video frames and screenshots for visual defects', 'writes posts and scripts from an approved brief']), 'pt-BR': ('1. Um **hook de SessionStart** carrega uma tabela curta de orquestração em toda sessão do Claude Code.\n2. O Claude analisa **todo pedido** e decide quais ferramentas ele precisa: nenhuma, uma ou várias. Você nunca precisa dizer qual usar. Ele anuncia o plano em uma linha, por exemplo:\n   > Plano: kraken-dev (site da padaria) → kraken-video (vídeo de lançamento)\n3. Cada especialista conduz a ferramenta real (o fluxo do Superpowers, a CLI do HyperFrames, um pipeline do OpenMontage…), pergunta antes de qualquer gasto e confere o resultado antes de dizer que terminou. Um catálogo liga cerca de 70 tipos de pedido à skill, ao pipeline ou ao agente exato.\n\nPerguntas rápidas recebem resposta direta; criar qualquer coisa, mesmo pequena, passa pelo `kraken-dev`.', 'Agentes que trabalham sozinhos', 'Agente', 'Faz', ['lê um projeto ou a web e traz fatos com fonte', 'roda renderizações e pipelines de vídeo longos', 'revisa o código com olhar novo antes de juntar', 'confere quadros de vídeo e telas procurando defeitos', 'escreve posts e roteiros a partir de um briefing aprovado']), 'es': ('1. Un **hook de SessionStart** carga una breve tabla de orquestación en cada sesión de Claude Code.\n2. Claude analiza **cada petición** y decide qué herramientas necesita: ninguna, una o varias. Nunca tienes que nombrar la herramienta. Anuncia el plan en una línea, por ejemplo:\n   > Plan: kraken-dev (sitio de la panadería) → kraken-video (video de lanzamiento)\n3. Cada especialista maneja la herramienta real (el flujo de Superpowers, la CLI de HyperFrames, un pipeline de OpenMontage…), pregunta antes de cualquier gasto y revisa el resultado antes de darlo por terminado. Un catálogo relaciona unos 70 tipos de petición con la skill, el pipeline o el agente exacto.\n\nLas preguntas rápidas reciben respuesta directa; crear cualquier cosa, aunque sea pequeña, pasa por `kraken-dev`.', 'Agentes que trabajan solos', 'Agente', 'Hace', ['lee un proyecto o la web y trae hechos con fuente', 'ejecuta renders y pipelines de video largos', 'revisa el código con ojos nuevos antes de fusionar', 'revisa fotogramas y capturas buscando defectos visuales', 'escribe posts y guiones a partir de un brief aprobado']), 'zh-CN': ('1. **SessionStart 钩子**会在每次 Claude Code 会话开始时加载一张简短的编排表。\n2. Claude 会分析**每一个请求**,判断需要哪些工具:不需要、一个或多个。你永远不必指定工具。它会用一行说明计划,例如:\n   > 计划: kraken-dev(面包店网站)→ kraken-video(发布视频)\n3. 每个专家驱动真实的工具(Superpowers 工作流、HyperFrames CLI、OpenMontage 流水线…),在任何花钱的操作前先询问,并在宣布完成前检查结果。一份目录把约 70 类请求对应到确切的 skill、流水线或智能体。\n\n简单问题直接回答;创建任何东西(哪怕很小)都会经过 `kraken-dev`。', '独立工作的智能体', '智能体', '用途', ['阅读项目或网页,带回附有来源的事实', '运行耗时的视频渲染和流水线', '合并前以全新视角审查代码', '检查视频帧和截图中的视觉缺陷', '根据已批准的简报撰写帖子和脚本']), 'ja': ('1. **SessionStart フック**が、Claude Code の各セッションに短いオーケストレーション表を読み込みます。\n2. Claude は**すべての依頼**を分析し、必要なツールを判断します(なし、1つ、または複数)。ツール名を指定する必要はありません。計画を1行で伝えます。例:\n   > 計画: kraken-dev(パン屋のサイト)→ kraken-video(ローンチ動画)\n3. 各スペシャリストが実際のツール(Superpowers のワークフロー、HyperFrames CLI、OpenMontage のパイプライン…)を動かし、費用がかかる前に確認し、完了を伝える前に結果を検証します。カタログが約70種類の依頼を、正確なスキル・パイプライン・エージェントに対応づけます。\n\n簡単な質問には直接答え、どんなに小さくても何かを作るときは `kraken-dev` を通ります。', '単独で動くエージェント', 'エージェント', '役割', ['プロジェクトやウェブを読み、出典付きの事実を持ち帰る', '長い動画レンダリングやパイプラインを実行する', 'マージ前に新しい視点でコードをレビューする', '動画のフレームや画面を確認し、見た目の不具合を探す', '承認済みのブリーフから投稿や台本を書く']), 'fr': ("1. Un **hook SessionStart** charge une courte table d'orchestration dans chaque session Claude Code.\n2. Claude analyse **chaque demande** et décide des outils nécessaires : aucun, un ou plusieurs. Vous n'avez jamais à nommer l'outil. Il annonce le plan en une ligne, par exemple :\n   > Plan : kraken-dev (site de la boulangerie) → kraken-video (vidéo de lancement)\n3. Chaque spécialiste pilote le vrai outil (le workflow de Superpowers, la CLI HyperFrames, un pipeline OpenMontage…), demande avant toute dépense et vérifie le résultat avant de dire que c'est fini. Un catalogue relie environ 70 types de demandes à la skill, au pipeline ou à l'agent exact.\n\nLes questions rapides reçoivent une réponse directe ; créer quoi que ce soit, même petit, passe par `kraken-dev`.", 'Agents qui travaillent seuls', 'Agent', 'Rôle', ['lit un projet ou le web et rapporte des faits sourcés', 'exécute les longs rendus et pipelines vidéo', 'relit le code avec un regard neuf avant la fusion', 'vérifie les images de vidéo et les captures à la recherche de défauts', "rédige posts et scripts à partir d'un brief validé"]), 'de': ('1. Ein **SessionStart-Hook** lädt in jede Claude-Code-Sitzung eine kurze Orchestrierungstabelle.\n2. Claude analysiert **jede Anfrage** und entscheidet, welche Werkzeuge sie braucht: keines, eines oder mehrere. Sie müssen das Werkzeug nie nennen. Der Plan wird in einer Zeile angekündigt, zum Beispiel:\n   > Plan: kraken-dev (Bäckerei-Website) → kraken-video (Launch-Video)\n3. Jeder Spezialist steuert das echte Werkzeug (den Superpowers-Workflow, die HyperFrames-CLI, eine OpenMontage-Pipeline…), fragt vor allem, was Geld kostet, und prüft das Ergebnis, bevor er „fertig" meldet. Ein Katalog ordnet rund 70 Arten von Anfragen der genauen Skill, Pipeline oder dem Agenten zu.\n\nKurze Fragen werden direkt beantwortet; alles, was gebaut wird, auch Kleines, läuft über `kraken-dev`.', 'Agenten, die allein arbeiten', 'Agent', 'Aufgabe', ['liest ein Projekt oder das Web und liefert Fakten mit Quelle', 'führt lange Video-Renderings und Pipelines aus', 'prüft Code mit frischem Blick vor dem Merge', 'prüft Videobilder und Screenshots auf visuelle Fehler', 'schreibt Posts und Skripte nach einem freigegebenen Briefing'])}

def build(code):
    t = dict(T[code])
    how, ah, ac1, ac2, adesc = KRAKEN_HOW[code]
    names = ['kraken-pesquisa', 'kraken-render', 'kraken-revisor', 'kraken-qa-visual', 'kraken-redator']
    agents = '\n'.join(f'| `{n}` | {d} |' for n, d in zip(names, adesc))
    t['how'] = f'''{how}

### {ah}

| {ac1} | {ac2} |
|---|---|
{agents}'''
    en = code == 'en'
    up = '' if en else '../../'
    def link_lang(c, name):
        if c == code:
            return f'<b>{name}</b>'
        if c == 'en':
            return f'<a href="{up}README.md">{name}</a>'
        return f'<a href="{"docs/i18n/" if en else ""}README.{c}.md">{name}</a>'
    switcher = ' | '.join(link_lang(c, n) for c, n in LANGS)
    rows = '\n'.join(
        f'| <img src="{up}assets/icons/{ic}.svg" width="28" alt=""> | {sp} | {ask} | {tool} | {LIC.get(tool, "—")} |'
        for ic, sp, ask, tool in t['rows'])
    col = t['col']
    projects = '\n'.join(f'- [{n}]({u}) — {l}' for n, u, l in PROJECTS)
    clone = 'git clone --recurse-submodules https://github.com/erickfcorrea/kraken\ncd kraken'
    body = f'''<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="{up}assets/kraken-banner-dark.svg">
    <img src="{up}assets/kraken-banner-light.svg" alt="{t['alt_banner']}" width="100%">
  </picture>
</p>

<p align="center">{switcher}</p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>{t['tagline']}</b></p>

{t['note']}

## {t['h_what']}

{t['what']}

## {t['h_tent']}

| {col[0]} | {col[1]} | {col[2]} | {col[3]} | {col[4]} |
|---|---|---|---|---|
{rows}

## {t['h_how']}

<p align="center"><img src="{up}assets/architecture.svg" alt="{t['alt_arch']}" width="100%"></p>

{t['how']}

<p align="center"><img src="{up}assets/kraken-demo.gif" alt="Kraken demo: a plain request becomes a plan across the right tools" width="100%"></p>

<sub>Made with HyperFrames by Kraken itself — source in <a href="{up}docs/demo-video/">docs/demo-video</a>.</sub>

## {t['h_install']}

{t['install_pre']}

**{t['win']}**

```powershell
{clone}
pwsh -File scripts/setup.ps1
```

**{t['unix']}**

```bash
{clone}
bash scripts/setup.sh
```

{t['install_post']}

## {t['h_move']}

{t['move']}

## {t['h_update']}

```bash
bash scripts/update.sh          # Windows: pwsh -File scripts/update.ps1
```

{t['update']}

## {t['h_credits']}

{t['credits']}

{projects}

## {t['h_sec']}

{t['sec']}

## {t['h_disc']}

{t['disc']}

---

<p align="center"><img src="{up}assets/kraken-logo.svg" width="64" alt=""></p>

{t['contrib']}
'''
    if en:
        body = body.replace('(NOVO-COMPUTADOR.md)', '(NOVO-COMPUTADOR.md)')
    return body.replace('\n\n\n', '\n\n')


os.makedirs(os.path.join(ROOT, 'docs', 'i18n'), exist_ok=True)
for code, _ in LANGS:
    path = os.path.join(ROOT, 'README.md') if code == 'en' else os.path.join(ROOT, 'docs', 'i18n', f'README.{code}.md')
    open(path, 'w', encoding='utf-8', newline='\n').write(build(code))
print('ok')


<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/kraken-banner-dark.svg">
    <img src="../../assets/kraken-banner-light.svg" alt="Kraken — um plugin, seis especialistas e uma equipe de 12" width="100%">
  </picture>
</p>

<p align="center"><a href="../../README.md">English</a> | <b>Português (Brasil)</b> | <a href="README.es.md">Español</a> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a> | <a href="README.fr.md">Français</a> | <a href="README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>Um plugin do Claude Code. Seis especialistas. Uma equipe de 12 que sabe a hora de agir.</b></p>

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
| <img src="../../assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | roteiros de lançamento, posts, campanhas, preço, oferta, funil | a equipe + vídeo + diagramas | — |
| <img src="../../assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | times de agentes de IA com metas e orçamento | Paperclip | MIT |

## Como funciona

<p align="center"><img src="../../assets/architecture.svg" alt="Como o Kraken direciona um pedido" width="100%"></p>

1. Um **hook de SessionStart** carrega uma tabela curta de orquestração em toda sessão do Claude Code.
2. O Claude analisa **todo pedido** e decide quais ferramentas ele precisa: nenhuma, uma ou várias. Você nunca precisa dizer qual usar. Ele anuncia o plano em uma linha, por exemplo:
   > Plano: kraken-dev (site da padaria) → kraken-video (vídeo de lançamento)
3. Cada especialista conduz a ferramenta real (o fluxo do Superpowers, a CLI do HyperFrames, um pipeline do OpenMontage…), pergunta antes de qualquer gasto e confere o resultado antes de dizer que terminou. Um catálogo liga mais de 100 tipos de pedido à skill, ao pipeline ou ao agente exato.

Perguntas rápidas recebem resposta direta; criar qualquer coisa, mesmo pequena, passa pelo `kraken-dev`.

### A equipe: 12 cargos, um Diretor

Você fala só com o Diretor, que é o próprio Claude na sua conversa. Ele passa cada tarefa para o cargo certo, confere o que volta e leva adiante: o Espião alimenta o Estrategista, que alimenta o Copywriter, e assim por diante. Pedido pequeno chama só quem precisa; "cuida do meu marketing" roda a esteira inteira. O trabalho fica salvo em `.agents/equipe/`, e outro chat continua de onde este parou. O mapa completo está em [TIMES.md](../../plugin/skills/kraken/TIMES.md).

| Nº | Cargo | Faz | Agentes |
|---|---|---|---|
| 1 | **Espião** | acha o ponto fraco dos concorrentes e o que o cliente pede e não recebe | `competitor-profiling` `customer-research` `reverse-engineer-marketing` `last30days` `agent-reach` `pesquisa` |
| 2 | **Estrategista** | monta a sua oferta em cima disso | `offers` `pricing` `product-marketing` `marketing-plan` `launch` `marketing-psychology` `marketing-council` |
| 3 | **Copywriter** | transforma a oferta em anúncio e em roteiro para você gravar no celular | `copywriting` `ad-creative` `emails` `lead-magnets` `redator` |
| 4 | **Editor** | corta os erros da gravação | `editor` `video` |
| 5 | **Motion designer** | coloca animações e legendas | `motion` `render` |
| 6 | **Social media** | planeja a semana inteira | `social` `content-strategy` |
| 7 | **Designer de carrossel** | entrega os posts em imagem | `carrossel` `diagram-design` |
| 8 | **Designer de página** | monta o site | `frontend-design` `ui-ux-pro-max` `taste` `cro` |
| 9 | **TI** | prepara domínio, hospedagem e pagamento | `ti` `archify` `graphify` `revisor` |
| 10 | **Gestor de tráfego** | prepara a campanha e mostra o que funciona e o que perde dinheiro | `trafego` `analytics` |
| 11 | **Comercial** | deixa pronta a resposta de cada cliente | `comercial` `sales-enablement` `prospecting` |
| 12 | **Diretor** | fala com você, passa as tarefas e confere a qualidade | `po` `pm` `tech-lead` `impeccable` `qa-visual` |

Nada vai ao ar sem o seu ok: agente nenhum publica, apaga, gasta ou instala sozinho.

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

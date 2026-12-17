# Kraken — Design

Data: 2026-12-16 · Autor do pedido: mantenedor do Kraken (erickfcorrea) · Status: aprovado

## 1. Intenção e o porquê

O mantenedor clonou seis repositórios open source muito bons (Superpowers, HyperFrames,
OpenMontage, Paperclip, diagram-design, yt-dlp) e quer **todas essas capacidades
disponíveis de uma vez só**, para que o Claude se organize sozinho e execute
qualquer tarefa da melhor forma: desenvolvimento, vídeo, design, marketing e
organização de agentes de trabalho.

Ele quer:

1. **Um repositório próprio, open source**, chamado **Kraken**, que reúne os seis
   (cada tentáculo é uma ferramenta).
2. **Um guia mestre** (`GUIA-MESTRE.md`): o plano que o Claude segue em todo projeto.
3. **Agentes especialistas separados por área**, que entram em ação
   automaticamente conforme o pedido.
4. **Um documento de migração** (`NOVO-COMPUTADOR.md`): em outra máquina, o mantenedor
   clona o Kraken, pede ao Claude para ler o documento e o Claude monta tudo.
5. **Instalação completa** de uma vez (decisão do mantenedor), incluindo Paperclip e
   OpenMontage.

Sucesso: O mantenedor pede "cria um vídeo do meu projeto X" ou "cria um app de Y" e o
Claude escolhe sozinho a ferramenta certa, sem que ele precise lembrar nomes de
repositórios. Em um computador novo, isso volta a funcionar com um clone mais um
pedido ao Claude.

## 2. Objetivos, não-objetivos e anti-objetivos

**Objetivos**
- Um repositório público `erickfcorrea/kraken` instalável como plugin do Claude Code.
- Roteamento automático do pedido para o especialista certo.
- Setup reproduzível em Windows (principal) e em macOS/Linux.
- Atualizar os seis originais com um comando.

**Não-objetivos**
- Reescrever ou "fundir" o código dos seis projetos. Eles continuam intactos.
- Criar um produto novo de vídeo ou de agentes.
- Substituir os plugins que já estão instalados (`engineering`, `marketing`,
  `divulgar-projeto` etc.). O Kraken convive com eles.

**Anti-objetivos (seria fracasso mesmo funcionando)**
- Um repositório gigante (gigabytes) com código copiado e desatualizado.
- Herdar a AGPL do OpenMontage no código do Kraken por copiar o código dele.
- Agentes que disparam por qualquer coisa e atrapalham pedidos simples.
- Um setup que quebra em silêncio: cada etapa precisa dizer se deu certo.
- Expor chaves de API ou dados pessoais no repositório público.

## 3. Restrições

- **Licenças:** Superpowers (MIT), Paperclip (MIT), diagram-design (MIT),
  HyperFrames (Apache-2.0), yt-dlp (Unlicense), OpenMontage (**AGPL-3.0**). O Kraken
  só *referencia* (submodule). Código próprio sob MIT. O README lista a licença de
  cada um.
- **Tamanho:** HyperFrames tem cerca de 2,1 GB e Paperclip cerca de 936 MB no
  disco. Os submodules guardam só a referência.
- **Ambiente atual:** Windows 11, Node 24.15, Python 3.12.6 e ffmpeg presentes;
  pnpm e bun ausentes; `make` provavelmente ausente no Windows (o
  `make setup` do OpenMontage precisa de um equivalente em PowerShell).
- **Requisitos dos projetos:** Paperclip pede Node ≥ 24.11
  (`npx paperclipai@latest onboard --yes`) e roda um servidor local. OpenMontage
  pede Python 3.10+, FFmpeg e Node 22/24/26; recursos de IA pedem chaves de API.
- **Plugins existentes:** Superpowers, HyperFrames e diagram-design já trazem
  `.claude-plugin/marketplace.json`. Instalar via
  `claude plugin marketplace add <repo>` + `claude plugin install <plugin>@<marketplace>`.
- Repositório público: nenhuma credencial, nenhum e-mail pessoal, nenhum caminho
  caminho absoluto de usuário fixo.

## 4. Abordagens consideradas

| Abordagem | Prós | Contras | Decisão |
|---|---|---|---|
| A) Copiar todo o código para dentro | Um lugar só | ~3,5 GB; AGPL contamina; perde atualizações | Rejeitada |
| **B) Repositório maestro com submodules** | Leve; licenças limpas; `git pull` traz melhorias; setup de 1 comando | Exige `--recurse-submodules` no clone | **Escolhida pelo mantenedor** |
| C) Só um CLAUDE.md global com instruções | Mínimo | Não é repositório, não é compartilhável, não automatiza instalação | Rejeitada |

## 5. Arquitetura (decidida)

```
kraken/
├─ .claude-plugin/
│  └─ marketplace.json       → marketplace "kraken"; plugin com source ./plugin
├─ plugin/                   → o plugin em si (leve; NÃO inclui vendor/)
│     .claude-plugin/plugin.json
├─ vendor/                   → git submodules (nomes em minúsculas)
│  ├─ superpowers/           obra/superpowers
│  ├─ hyperframes/           heygen-com/hyperframes
│  ├─ openmontage/           OpenMontageInc/OpenMontage
│  ├─ paperclip/             paperclipai/paperclip
│  ├─ diagram-design/        cathrynlavery/diagram-design
│  └─ yt-dlp/                yt-dlp/yt-dlp
├─ plugin/ (continuação)
│     skills/kraken/            roteador (mapa pedido → especialista → ferramenta)
│     skills/kraken-dev/        especialistas = skills, rodam na conversa principal
│     skills/kraken-video/
│     skills/kraken-diagramas/
│     skills/kraken-marketing/
│     skills/kraken-operacoes/
│     agents/kraken-render.md   subagente: renderizações/pipelines longos sem diálogo
│     agents/kraken-pesquisa.md subagente: levantar material/referências em paralelo
│     hooks/hooks.json + session-start  (SessionStart, script cross-platform)
├─ scripts/
│  ├─ setup.ps1              → Windows
│  ├─ setup.sh               → macOS/Linux
│  ├─ doctor.ps1 / doctor.sh → verifica cada ferramenta e imprime ✓/✗
│  └─ update.ps1 / update.sh → atualiza submodules e plugins
├─ GUIA-MESTRE.md
├─ NOVO-COMPUTADOR.md
├─ README.md                 → visão geral, instalação, tabela de licenças, créditos
├─ THIRD_PARTY.md            → licença e link de cada projeto referenciado
└─ LICENSE                   → MIT (apenas código do Kraken)
```

### 5.1 Os especialistas

Os especialistas são **skills**, não subagentes: rodam na conversa principal, podem
conversar com o usuário no meio da tarefa (brainstorming do Superpowers, aprovação
de custo de API) e o `kraken-marketing` pode encadear os outros. Subagentes ficam só
para trabalho autônomo e sem diálogo (renderizar, pesquisar em paralelo).

| Agente | Quando entra | Usa |
|---|---|---|
| `kraken-dev` | criar/alterar software, bugs, testes, revisão, PR | Superpowers (brainstorming → writing-plans → TDD → verification…) |
| `kraken-video` | qualquer vídeo: demo de projeto, explicativo, corte, legenda, baixar referência | HyperFrames (vídeo a partir de HTML, demos de produto, legendas), OpenMontage (pipelines completos: narração, B-roll, talking head, podcast → clipes), yt-dlp (baixar referências/material próprio) |
| `kraken-diagramas` | diagramas, arquitetura, fluxos, gráficos editoriais | diagram-design |
| `kraken-marketing` | roteiros, posts, campanhas, divulgação de projeto | coordena `kraken-video` + `kraken-diagramas`; usa skills de marketing já instaladas |
| `kraken-operacoes` | montar times de agentes, metas, tarefas recorrentes, "empresa de agentes" | Paperclip, **gerenciado por fora**: o Claude inicia o servidor local, cria empresa, agentes, metas e tarefas pela CLI/API e mostra o painel. Os agentes contratados no Paperclip podem ser instâncias do Claude Code (adaptador do próprio Paperclip); as skills `paperclip*` internas vão só para esses agentes contratados, não para o Claude principal. |

Regra de escolha no vídeo (o roteador explica): demo de produto, motion graphics ou
vídeo a partir do site/projeto → **HyperFrames**; produção longa com narração,
geração de imagem/vídeo por IA, avatar ou corte de podcast → **OpenMontage**;
material de terceiros só para referência e respeitando direitos autorais → **yt-dlp**.

### 5.2 Ativação

- O plugin Kraken registra o hook SessionStart. Ele injeta um texto curto (menos
  de 40 linhas): a tabela de especialistas e a instrução de usar a skill `kraken`
  quando o pedido cair em vídeo, diagramas, marketing ou operações.
- Desenvolvimento continua com o bootstrap do Superpowers (que já se carrega
  sozinho). O Kraken não duplica isso; o `kraken-dev` aponta para ele.
- Pedidos simples (pergunta rápida, edição pequena) não acionam especialista.
- Precedência: instruções do usuário (CLAUDE.md, pedidos diretos) > Kraken > padrão.

### 5.3 Setup completo (`setup.ps1` / `setup.sh`)

Etapas, com cada uma imprimindo ✓/✗ e seguindo adiante em caso de falha (no fim,
um resumo do que falhou):

1. Conferir pré-requisitos: git, Node ≥ 24.11, Python ≥ 3.10, ffmpeg. Instalar
   pnpm via `corepack enable` se faltar. Sugerir comando (winget/brew/apt) para o
   que não der para instalar sozinho.
2. `git submodule update --init --recursive`.
3. Plugins do Claude Code: adicionar os marketplaces e instalar `superpowers`,
   `hyperframes` e `diagram-design` a partir dos repositórios oficiais no GitHub
   (para receber atualizações), e o próprio `kraken` a partir da pasta local.
4. yt-dlp: `pip install -e vendor/yt-dlp` (ou `pip install yt-dlp`) e conferir com `yt-dlp --version`.
5. OpenMontage: venv em `vendor/openmontage/.venv`, `pip install -r requirements.txt`,
   `npm install` em `remotion-composer`. Equivalente ao `make setup`, sem exigir `make`.
   Criar `.env` a partir do exemplo, **sem chaves**.
6. Paperclip: `npx paperclipai@latest onboard --yes` (instância local). Não sobe
   o servidor permanentemente; o agente `kraken-operacoes` inicia quando precisar.
7. HyperFrames CLI: `npx hyperframes --version` para aquecer o cache.
8. Rodar `doctor` e mostrar o resumo.

Flag `--sem-pesados` para pular as etapas 5 e 6 (útil em máquina fraca).

### 5.4 GUIA-MESTRE.md

O "plano gigante" para o Claude, em português:
- filosofia (por que cada ferramenta existe, quando NÃO usar);
- fluxo padrão de qualquer projeto: entender → planejar → executar → verificar → entregar;
- receitas prontas: "vídeo de divulgação de um projeto meu", "app do zero",
  "diagrama de arquitetura", "série de posts com vídeo", "montar time de agentes";
- combinação entre especialistas (ex.: dev termina feature → diagramas gera a
  arquitetura → vídeo faz a demo → marketing escreve os posts);
- onde ficam as saídas: na pasta do projeto do usuário. Exceção: o OpenMontage trabalha em `vendor/openmontage/projects/<id>/` (contrato dele) e o arquivo final é copiado para o projeto do usuário;
- regras de segurança: chaves só em `.env` ignorado; direitos autorais no yt-dlp;
  custo de APIs pagas (perguntar antes de gastar).

### 5.5 NOVO-COMPUTADOR.md

Escrito para **o Claude ler** em uma máquina nova, com uma seção curta para o usuário:
1. Usuário: `git clone --recurse-submodules https://github.com/erickfcorrea/kraken`,
   abrir o Claude Code na pasta e dizer "leia NOVO-COMPUTADOR.md e configure tudo".
2. Claude: checklist passo a passo (rodar setup, interpretar falhas, instalar
   pré-requisitos com permissão, pedir chaves de API ao usuário e gravar no `.env`
   local, rodar doctor, fazer um teste rápido por especialista).
3. Como confirmar que funcionou: abrir sessão nova e pedir "cria um vídeo curto de
   teste"; o roteador deve acionar `kraken-video`.

### 5.6 Atualização

`update` executa `git submodule update --remote`, `claude plugin update` para cada
plugin e mostra o que mudou. Versão dos submodules fica fixada no commit; atualizar
é ação explícita.

### 5.7 README público (vitrine do GitHub)

- `README.md` **em inglês** (texto principal da vitrine).
- Seletor de idiomas no topo, no padrão do OpenMontage:
  `English | Português (Brasil) | Español | 简体中文 | 日本語 | Français | Deutsch`,
  cada um apontando para `docs/i18n/README.<código>.md` (pt-BR, es, zh-CN, ja, fr, de).
  Todas as traduções têm o mesmo conteúdo do inglês. Um aviso no topo de cada uma
  indica que o inglês é a referência.
- Visual:
  - **banner/logo próprio** do Kraken em SVG, com versão clara e escura via
    `<picture>`: um kraken estilizado cujos tentáculos seguram ícones genéricos
    (código, claquete, diagrama, megafone, organograma). Arte original, **sem
    logos de terceiros**;
  - **diagrama de arquitetura** (pedido → roteador → especialistas → ferramentas)
    gerado com o próprio diagram-design e exportado em SVG/PNG;
  - **cartões dos tentáculos**: uma tabela com ícone, especialista, ferramenta,
    link do projeto original e licença;
  - **badges**: licença MIT, plataformas (Windows/macOS/Linux), "Claude Code plugin";
  - GIF/vídeo de demonstração **gerado com HyperFrames** (o próprio Kraken se
    divulgando). Opcional na primeira versão; o espaço fica reservado.
- Imagens em `assets/` (otimizadas, < 500 KB cada).
- Seções: What is Kraken · The tentacles · How it works · Install (1 comando) ·
  Moving to a new computer · Updating · Credits & licenses · Security · Disclaimer.

### 5.8 Licenças, créditos e segurança

Arquivos:
- `LICENSE`: MIT, cobre **apenas** o código e os textos do Kraken.
- `THIRD_PARTY_NOTICES.md`: para cada projeto, nome, autor/copyright, licença
  (MIT / Apache-2.0 / AGPL-3.0 / Unlicense), link do repositório e link do texto da
  licença. Explica que os projetos são **referenciados como git submodules**, que
  não são modificados nem redistribuídos dentro do Kraken, e que cada um continua
  sob a própria licença.
  - **OpenMontage (AGPL-3.0):** aviso explícito. Usar como ferramenta não contamina
    o Kraken. Quem **modificar** o OpenMontage e oferecer o resultado como serviço
    pela rede precisa publicar o código modificado conforme a AGPL.
  - **HyperFrames (Apache-2.0):** preservar o arquivo NOTICE/LICENSE do original
    (o submodule já preserva); menção às marcas HeyGen/HyperFrames.
- `DISCLAIMER` (seção do README e do THIRD_PARTY_NOTICES): o Kraken é independente
  e **não é afiliado, endossado ou patrocinado** pelos autores dos projetos
  referenciados nem pela Anthropic. Os nomes e marcas pertencem aos respectivos
  donos.
- **Uso responsável do yt-dlp:** baixar apenas conteúdo próprio, licenciado ou de
  domínio público; respeitar direitos autorais e os termos de uso das plataformas.
  O `kraken-video` lembra disso ao usar yt-dlp.
- **Custos e serviços de terceiros:** OpenMontage, HyperFrames e Paperclip podem
  chamar APIs pagas; o usuário é responsável pelas chaves e pelos custos. Os agentes
  perguntam antes de gastar.
- `SECURITY.md`: como reportar vulnerabilidades (GitHub Private Vulnerability
  Reporting, sem e-mail pessoal); escopo (só o código do Kraken; falhas dos
  projetos originais vão para os mantenedores deles); política de segredos.
- `CONTRIBUTING.md` e `CODE_OF_CONDUCT.md` (Contributor Covenant).
- Proteções técnicas:
  - `.gitignore` cobrindo `.env*`, `*.key`, `*.pem`, `credentials*.json`,
    `node_modules/`, `.venv/`, saídas de renderização;
  - `.env.example` só com nomes de variáveis, sem valores;
  - os scripts nunca imprimem chaves e nunca gravam segredos fora do `.env` local;
  - checagem local antes do push (o script `doctor` procura padrões de segredos nos
    arquivos rastreados);
  - no GitHub: ativar **secret scanning + push protection**, **Dependabot** para
    `gitsubmodule` e GitHub Actions, e **branch protection** na `main`;
  - workflow de CI mínimo: lint dos scripts (shellcheck/PSScriptAnalyzer),
    validação dos JSON do plugin e checagem de links do README;
  - os agentes nunca executam scripts baixados da internet sem mostrar ao usuário.

## 6. Decisões do mantenedor

- Abordagem B (submodules), nome **Kraken**, instalação **completa**, open source.
- README em inglês, com traduções (pt-BR e principais idiomas) e visual caprichado.
- Licenças, avisos e segurança completos para evitar problemas.
- Duas branches: `main` (estável, publicada) e `homo` (homologação). Mudanças entram
  primeiro na `homo` e só vão para a `main` depois de testadas. Ambas protegidas no GitHub.
- Design aprovado em 2026-12-16.

## 7. Decisões minhas (Claude), corrigíveis

- Repositório público `erickfcorrea/kraken`, licença MIT para o código próprio.
- Agentes, guias e mensagens em português; README em português com resumo em inglês.
- Cinco especialistas como **skills** (não subagentes), mais dois subagentes de trabalho autônomo (5.1).
- Plugin em `plugin/` (subpasta), para a instalação não copiar `vendor/`.
- OpenMontage roda no próprio diretório (contrato dele); o resultado final é copiado para o projeto do usuário.
- Paperclip gerenciado por fora pelo Claude (5.1).
- Público-alvo: qualquer pessoa. Agentes e guias falam em "o usuário", sem dados pessoais.
- Submodules em `vendor/` com nomes em minúsculas.
- Plugins instalados dos repositórios oficiais (e não dos submodules), para receber
  atualizações; os submodules servem para código, CLIs e consulta.
- Pasta local: `GIT-CLONE/kraken`, ao lado dos clones existentes (sem caminho absoluto no repo).
- Criar o repositório no GitHub e dar push só após o mantenedor ver o resultado e confirmar.

## 8. Deixado para quem constrói

- Texto exato dos agentes e da skill roteadora (seguindo 5.1/5.2).
- Detalhes dos scripts e mensagens de erro.
- Formato exato do hook (seguir o padrão do hook do Superpowers, que já funciona no Windows).

## 9. Verificação

- `doctor` passa em todas as etapas nesta máquina.
- Sessão nova do Claude Code: o hook do Kraken aparece no contexto e um pedido de
  vídeo aciona a skill `kraken` → `kraken-video`.
- Simular máquina nova: clonar o repo em outra pasta com `--recurse-submodules` e
  seguir `NOVO-COMPUTADOR.md` até o doctor passar.

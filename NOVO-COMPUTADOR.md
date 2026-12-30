# Kraken em um computador novo

Este documento é escrito para o **Claude** ler e executar. O usuário só precisa
fazer a parte curta abaixo.

## Para o usuário

1. Instale o [Git](https://git-scm.com/downloads) e o [Claude Code](https://claude.com/claude-code).
2. Abra um terminal na pasta onde quer guardar o Kraken e rode:

   ```bash
   git clone --recurse-submodules https://github.com/erickfcorrea/kraken
   cd kraken
   claude
   ```

3. Diga ao Claude: **"leia NOVO-COMPUTADOR.md e configure tudo"**.

O download é grande (os projetos juntos têm alguns gigabytes). O Claude vai
pedir sua permissão antes de instalar programas no sistema e vai pedir as chaves
de API que você quiser usar.

## Para o Claude

Siga os passos em ordem. Em cada um, mostre ao usuário o resultado em uma linha.
Não pule a verificação.

### 1. Conferir onde você está

- A pasta atual deve conter `.claude-plugin/marketplace.json`, `plugin/` e `scripts/`.
  Se não contiver, peça ao usuário para abrir o Claude Code dentro da pasta `kraken`.
- Descubra o sistema: Windows (PowerShell) ou macOS/Linux (bash).

### 2. Rodar o setup

- Windows: `pwsh -NoProfile -File scripts/setup.ps1`
- macOS/Linux: `bash scripts/setup.sh`

Para ver antes o que será feito: `-DryRun` (Windows) ou `--dry-run`.
Máquina fraca ou sem espaço: `-SemPesados` / `--sem-pesados` (pula OpenMontage e Paperclip).

**No Kali**, instale tudo de uma vez antes (o Node do próprio Kali serve):

```bash
sudo apt update && sudo apt install -y git nodejs npm python3 python3-venv ffmpeg unzip chromium whisper.cpp
```

Rode o setup com o seu usuário, **sem `sudo`**. Se o Claude Code veio pelo `npm` e não abre, o setup mostra
o comando que conserta: o npm 12 do Kali pula scripts de instalação.

Se o clone foi feito sem `--recurse-submodules`, não tem problema: a etapa 2 do
setup baixa os submodules.

### 3. Ler o resumo e resolver o que faltou

O setup termina com um resumo. Para cada linha com ✗:

| Falta | O que fazer (peça permissão antes de instalar) |
|---|---|
| git | Windows: `winget install Git.Git` · macOS: `xcode-select --install` · Linux: `sudo apt install git` |
| node ≥ 24.11 | Windows: `winget install OpenJS.NodeJS` · macOS: `brew install node` · Linux: [nodejs.org](https://nodejs.org/) |
| python ≥ 3.10 | Windows: `winget install Python.Python.3.12` · macOS: `brew install python` · Linux: `sudo apt install python3 python3-venv` |
| ffmpeg | Windows: `winget install Gyan.FFmpeg` · macOS: `brew install ffmpeg` · Linux: `sudo apt install ffmpeg` |
| npm | Linux: `sudo apt install npm` (no Kali e no Debian é separado do Node) |
| unzip, bibliotecas do Chrome | Linux: `sudo apt install unzip chromium` |
| claude CLI | Reinstale o Claude Code e abra um terminal novo |
| plugin X | Rode o setup de novo; persistindo, mostre o log indicado no resumo |

Depois de instalar algo, **abra um terminal novo** (para o PATH atualizar) e rode
o setup de novo. Ele pode rodar quantas vezes for preciso: o que já está pronto é pulado.

### 4. Chaves de API (opcional)

Pergunte ao usuário quais serviços ele quer usar. Nada aqui é obrigatório: sem
chaves, o Kraken usa as opções gratuitas.

- Vídeo com IA (OpenMontage): as chaves vão em `vendor/openmontage/.env`. A lista
  completa está em `vendor/openmontage/.env.example`. As mais comuns são
  `OPENAI_API_KEY`, `ELEVENLABS_API_KEY`, `FAL_KEY`, `PEXELS_API_KEY` e `HEYGEN_API_KEY`.
- Paperclip: a configuração fica onde o `onboard` indicar.

Regras:
- Grave a chave direto no arquivo `.env`. **Nunca** a repita na conversa, em log ou em commit.
- Depois de gravar, confira com `git status` que nenhum `.env` aparece para commit.

### 5. Doctor

- Windows: `pwsh -NoProfile -File scripts/doctor.ps1`
- macOS/Linux: `bash scripts/doctor.sh`

O resultado esperado é `✓ Tudo certo.`. Mostre ao usuário qualquer ✗ que sobrar.

### 6. Teste rápido de cada especialista

Faça um teste pequeno e barato de cada um (sem API paga):

| Especialista | Teste |
|---|---|
| `kraken-dev` | Confirmar que a skill `superpowers:brainstorming` aparece na lista de skills |
| `kraken-video` | `npx hyperframes init teste-do-kraken --skip-skills --skill=hyperframes` numa pasta temporária e `npx hyperframes check --json` |
| `kraken-diagramas` | Confirmar que a skill `diagram-design:diagram-design` aparece na lista de skills |
| `kraken-operacoes` | `npx paperclipai@latest doctor` |
| yt-dlp | `.tools-venv/Scripts/python.exe -m yt_dlp --version` (Windows) ou `.tools-venv/bin/python -m yt_dlp --version` |

Apague as pastas temporárias de teste ao terminar.

## Como confirmar que funcionou

1. Feche e abra o Claude Code (os plugins carregam no início da sessão).
2. No começo da nova sessão, o contexto deve mostrar o bloco `<KRAKEN>` com a
   tabela de especialistas.
3. Peça: "quero um vídeo curto de teste mostrando o texto Olá Kraken". O Claude
   deve anunciar o uso de `kraken-video` e propor HyperFrames.

Se o bloco `<KRAKEN>` não aparecer, confira com `claude plugin list` que
`kraken@kraken` está instalado e habilitado e rode o doctor.

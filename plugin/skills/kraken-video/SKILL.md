---
name: kraken-video
description: Use quando o usuário pedir qualquer vídeo — demo de projeto, explicativo, anúncio, corte, legenda, narração, dublagem, vídeo vertical —, uma apresentação para apresentar ao vivo, ou quiser baixar um vídeo de referência.
---

# kraken-video — vídeo com HyperFrames, OpenMontage e yt-dlp

## Qual ferramenta

| Situação | Ferramenta | Por quê |
|---|---|---|
| Demo de produto ou projeto, motion graphics, vídeo a partir de um site, legendas animadas, vertical para redes | **HyperFrames** | HTML vira vídeo; renderização determinística; editável no Studio |
| Produção longa com roteiro, narração por IA, imagens/vídeos gerados por IA, avatar, B-roll, cortes de podcast, dublagem | **OpenMontage** | pipelines completos de produção com revisão por etapas |
| Baixar material de referência ou o próprio conteúdo do usuário | **yt-dlp** | baixa de centenas de sites |

Na dúvida entre HyperFrames e OpenMontage, apresente as duas opções em uma linha
cada e recomende uma.

## HyperFrames

- Siga a skill `hyperframes:hyperframes` (instalada pelo setup). Comandos via
  `npx hyperframes <comando>`.
- Projeto novo: `npx hyperframes init <pasta> --skip-skills --skill=hyperframes`
  dentro da pasta do projeto do usuário.
- Site como assunto: `npx hyperframes capture <url> --json`.
- Ciclo: `npx hyperframes lint` → `npx hyperframes check --json` →
  `npx hyperframes snapshot` (olhe os PNGs) → `npx hyperframes preview --background`.
- Render final: `npx hyperframes render --quality delivery -o <saida>.mp4`.
  Confira duração e resolução com `ffprobe`.
- Render cloud (`cloud render`) é pago: pergunte antes.
- Skills extras do HyperFrames, conforme o pedido:
  - apresentação/slides ao vivo → `hyperframes:slideshow`;
  - transições, títulos e overlays prontos (≈450 blocos) → `hyperframes:hyperframes-registry`;
  - música, efeitos, ícones, logos, voz → `hyperframes:media-use`;
  - design no Figma → `hyperframes:figma`;
  - recriar um vídeo existente → `hyperframes:reverse-any-video`;
  - estilo pronto (explicativo, finanças, ciência) → `hyperframes:style-sampling`;
  - projeto Remotion → `hyperframes:remotion-to-hyperframes`.
- Antes de entregar, peça ao agente `kraken-qa-visual` para conferir os PNGs do
  `snapshot` (texto cortado, sobreposição, contraste).

## OpenMontage

- Trabalha **dentro da pasta dele**: `${KRAKEN_HOME}/vendor/openmontage`. Leia
  `AGENT_GUIDE.md` dessa pasta antes de começar e siga a "Rule Zero" (toda
  produção passa por um pipeline).
- Python do OpenMontage: `vendor/openmontage/.venv` (criado pelo setup).
- Preflight obrigatório (o guia mostra o comando com `registry.provider_menu_summary()`).
  Traduza o resultado para o usuário: o que já funciona e o que pede chave de API.
- Saídas ficam em `vendor/openmontage/projects/<id>/` (contrato do OpenMontage).
  No fim, **copie o arquivo final** para a pasta do projeto do usuário e diga o caminho.
- Pipelines: `animated-explainer`, `screen-demo`, `talking-head`, `clip-factory`,
  `podcast-repurpose`, `cinematic`, `animation`, `character-animation`, `hybrid`,
  `avatar-spokesperson`, `localization-dub`, `documentary-montage`.
- Provedor de voz, imagem e vídeo: use os seletores (`tts_selector`,
  `image_selector`, `video_selector`), que escolhem o disponível mais barato.

## yt-dlp

- O yt-dlp fica no ambiente de ferramentas do Kraken (não depende do PATH):
  - Windows: `& "$env:KRAKEN_HOME/.tools-venv/Scripts/python.exe" -m yt_dlp ...`
  - macOS/Linux: `"${KRAKEN_HOME}/.tools-venv/bin/python" -m yt_dlp ...`
- Baixar: `... -m yt_dlp -o "<pasta>/%(title)s.%(ext)s" <url>`. Só áudio: `... -m yt_dlp -x --audio-format mp3 <url>`.
- **Somente** conteúdo do próprio usuário, licenciado, Creative Commons ou de
  domínio público. Respeite direitos autorais e os termos de uso da plataforma.
  Em caso de dúvida, pergunte ao usuário se ele tem direito de uso.

## Custo

Antes de qualquer chamada que gaste dinheiro (TTS, geração de imagem/vídeo,
avatar, render cloud), mostre ao usuário: o provedor, o que será gerado e o custo
estimado. Só siga com um "sim". Prefira as opções gratuitas (Piper TTS, stock
gratuito, render local) quando servirem.

## Trabalho longo

Renderizações e pipelines demorados sem necessidade de conversa: delegue ao
subagente `kraken-render`, passando a pasta, o comando e o arquivo de saída
esperado. Conversas, escolhas e aprovações ficam aqui, com o usuário.

## Entrega

Diga o caminho do arquivo final, a duração e a resolução, e ofereça o próximo
passo (legenda, versão vertical, posts via `kraken-marketing`).

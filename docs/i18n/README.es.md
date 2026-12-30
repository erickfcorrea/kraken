<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/kraken-banner-dark.svg">
    <img src="../../assets/kraken-banner-light.svg" alt="Kraken — un plugin, seis especialistas y un equipo de 12" width="100%">
  </picture>
</p>

<p align="center"><a href="../../README.md">English</a> | <a href="README.pt-BR.md">Português (Brasil)</a> | <b>Español</b> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a> | <a href="README.fr.md">Français</a> | <a href="README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>Un plugin de Claude Code. Seis especialistas. Un equipo de 12 que sabe cuándo actuar.</b></p>

> Traducción del README en inglés. Si hay diferencias, vale la [versión en inglés](../../README.md).

## Qué es Kraken

Kraken convierte excelentes proyectos de código abierto en **un solo plugin de Claude Code**. Pides con tus palabras y un enrutador elige al especialista correcto: desarrollar software, hacer videos, dibujar diagramas, promocionar un proyecto o dirigir un equipo de agentes de IA.

Las herramientas grandes viven en `vendor/` como **git submodules**: siempre recibes el trabajo más reciente de sus autores. Las skills más pequeñas vienen dentro del plugin, así que basta un solo repositorio. Cada una conserva su propia licencia y su crédito.

## Los tentáculos

|  | Especialista | Pide… | Usa | Licencia |
|---|---|---|---|---|
| <img src="../../assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | apps, funciones, correcciones, pruebas, revisiones | Superpowers | MIT |
| <img src="../../assets/icons/video.svg" width="28" alt=""> | `kraken-video` | videos demo, explicativos, subtítulos, clips verticales | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="../../assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | arquitectura, diagramas de flujo, líneas de tiempo, gráficos | diagram-design | MIT |
| <img src="../../assets/icons/design.svg" width="28" alt=""> | `kraken-design` | sitios, landing pages, dashboards, identidad visual | taste-skill · ui-ux-pro-max · Impeccable | MIT · Apache-2.0 |
| <img src="../../assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | guiones de lanzamiento, posts, campañas, precios, ofertas, embudo | cuatro equipos de agentes + video + diagramas | — |
| <img src="../../assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | equipos de agentes de IA con metas y presupuesto | Paperclip | MIT |

## Cómo funciona

<p align="center"><img src="../../assets/architecture.svg" alt="Cómo Kraken enruta un pedido" width="100%"></p>

1. Un **hook de SessionStart** carga una breve tabla de orquestación en cada sesión de Claude Code.
2. Claude analiza **cada petición** y decide qué herramientas necesita: ninguna, una o varias. Nunca tienes que nombrar la herramienta. Anuncia el plan en una línea, por ejemplo:
   > Plan: kraken-dev (sitio de la panadería) → kraken-video (video de lanzamiento)
3. Cada especialista maneja la herramienta real (el flujo de Superpowers, la CLI de HyperFrames, un pipeline de OpenMontage…), pregunta antes de cualquier gasto y revisa el resultado antes de darlo por terminado. Un catálogo relaciona más de 100 tipos de petición con la skill, el pipeline o el agente exacto.

Las preguntas rápidas reciben respuesta directa; crear cualquier cosa, aunque sea pequeña, pasa por `kraken-dev`.

### El equipo: 12 puestos, un Director

Hablas solo con el Director, que es el propio Claude en tu chat. Pasa cada tarea al puesto correcto, revisa lo que vuelve y lo entrega al siguiente: el Espía alimenta al Estratega, que alimenta al Copywriter, y así sucesivamente. Un pedido pequeño llama solo a quien hace falta; "encárgate de mi marketing" recorre toda la línea. El trabajo queda en `.agents/equipe/`, y otro chat puede seguir donde este paró. El mapa completo está en [TIMES.md](../../plugin/skills/kraken/TIMES.md).

| Nº | Puesto | Hace | Agentes |
|---|---|---|---|
| 1 | **Espía** | encuentra el punto débil de la competencia y lo que el cliente pide y no recibe | `competitor-profiling` `customer-research` `reverse-engineer-marketing` `last30days` `agent-reach` `pesquisa` |
| 2 | **Estratega** | arma tu oferta a partir de eso | `offers` `pricing` `product-marketing` `marketing-plan` `launch` `marketing-psychology` `marketing-council` |
| 3 | **Copywriter** | convierte la oferta en anuncio y en un guion para grabar con el móvil | `copywriting` `ad-creative` `emails` `lead-magnets` `redator` |
| 4 | **Editor** | corta los errores de la grabación | `editor` `video` |
| 5 | **Motion designer** | pone animaciones y subtítulos | `motion` `render` |
| 6 | **Social media** | planifica toda la semana | `social` `content-strategy` |
| 7 | **Diseñador de carruseles** | entrega los posts en imagen | `carrossel` `diagram-design` |
| 8 | **Diseñador de páginas** | monta el sitio | `frontend-design` `ui-ux-pro-max` `taste` `cro` |
| 9 | **TI** | prepara dominio, hosting y pago | `ti` `archify` `graphify` `revisor` |
| 10 | **Gestor de anuncios** | prepara la campaña y muestra qué funciona y qué pierde dinero | `trafego` `analytics` |
| 11 | **Comercial** | deja lista la respuesta a cada cliente | `comercial` `sales-enablement` `prospecting` |
| 12 | **Director** | habla contigo, reparte las tareas y revisa la calidad | `po` `pm` `tech-lead` `impeccable` `qa-visual` |

Nada se publica sin tu ok: ningún agente publica, borra, gasta ni instala por su cuenta.

<p align="center"><img src="../../assets/kraken-demo.gif" alt="Kraken demo: a plain request becomes a plan across the right tools" width="100%"></p>

<sub>Made with HyperFrames by Kraken itself — source in <a href="../../docs/demo-video/">docs/demo-video</a>.</sub>

## Instalación

Necesitas Git, [Claude Code](https://claude.com/claude-code), Node.js ≥ 24.11, Python ≥ 3.10 y FFmpeg. El setup lo comprueba todo y te dice cómo instalar lo que falte.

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

Luego reinicia Claude Code. Usa `--dry-run` (`-DryRun`) para ver cada paso sin ejecutarlo, o `--sem-pesados` (`-SemPesados`) para omitir las partes pesadas (OpenMontage y Paperclip). Volver a ejecutar el setup es seguro: los pasos terminados se omiten.

## Cambiar de computadora

Clona el repositorio, abre Claude Code dentro de él y di:

> **"leia NOVO-COMPUTADOR.md e configure tudo"** ("lee NOVO-COMPUTADOR.md y configura todo")

[`NOVO-COMPUTADOR.md`](../../NOVO-COMPUTADOR.md) está escrito para Claude: ejecuta el setup, resuelve lo que falte (preguntándote antes), guarda tus claves de API solo en archivos `.env` locales y prueba cada especialista. [`GUIA-MESTRE.md`](../../GUIA-MESTRE.md) es la guía maestra que Claude sigue en cada proyecto.

## Actualizar

```bash
bash scripts/update.sh          # Windows: pwsh -File scripts/update.ps1
```

Descarga la versión más reciente de los seis proyectos y de los plugins. Comprueba todo con `scripts/doctor.sh` (o `doctor.ps1`).

## Créditos y licencias

Los archivos propios de Kraken usan la licencia MIT. Cada proyecto de abajo pertenece a sus autores y conserva su propia licencia; Kraken referencia los más grandes como submodule e incluye las skills más pequeñas con su licencia. Los detalles, incluida la nota sobre la AGPL de OpenMontage, están en [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

Skills incluidas en el plugin: [Impeccable](https://github.com/pbakaus/impeccable), [Archify](https://github.com/tt-a1i/archify) and [Graphify](https://github.com/Graphify-Labs/graphify) (Apache-2.0); [marketingskills](https://github.com/coreyhaines31/marketingskills), [last30days](https://github.com/mvanhorn/last30days-skill) and [Agent Reach](https://github.com/Panniantong/Agent-Reach) (MIT).

## Seguridad

Kraken nunca guarda claves de API en el repositorio. Las claves viven en archivos `.env` locales que git ignora, los scripts nunca las muestran y un escaneo de secretos se ejecuta en local (`scripts/scan-secrets.sh`) y en CI. ¿Encontraste una vulnerabilidad? Usa **Private vulnerability reporting**: consulta [SECURITY.md](../../SECURITY.md).

## Aviso legal

Kraken es un proyecto comunitario independiente, **sin afiliación** con los autores de los proyectos anteriores, HeyGen ni Anthropic, y sin su respaldo. Algunas herramientas pueden usar APIs de pago: las claves y los costos son tuyos, y los agentes de Kraken preguntan antes de gastar. Usa yt-dlp solo para contenido que tengas derecho a descargar.

---

<p align="center"><img src="../../assets/kraken-logo.svg" width="64" alt=""></p>

Las contribuciones son bienvenidas: lee [CONTRIBUTING.md](../../CONTRIBUTING.md). Los pull requests van a la rama `homo`.

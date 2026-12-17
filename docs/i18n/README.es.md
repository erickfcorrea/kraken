<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../../assets/kraken-banner-dark.svg">
    <img src="../../assets/kraken-banner-light.svg" alt="Kraken — un plugin, cinco especialistas" width="100%">
  </picture>
</p>

<p align="center"><a href="../../README.md">English</a> | <a href="README.pt-BR.md">Português (Brasil)</a> | <b>Español</b> | <a href="README.zh-CN.md">简体中文</a> | <a href="README.ja.md">日本語</a> | <a href="README.fr.md">Français</a> | <a href="README.de.md">Deutsch</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/license-MIT-0f2a44?style=flat-square" alt="MIT">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-ff6b4a?style=flat-square" alt="Claude Code plugin">
  <img src="https://img.shields.io/badge/Windows%20%C2%B7%20macOS%20%C2%B7%20Linux-supported-14b8a6?style=flat-square" alt="Windows, macOS, Linux">
</p>

<p align="center"><b>Un plugin de Claude Code. Seis proyectos de código abierto. Cinco especialistas que saben cuándo actuar.</b></p>

> Traducción del README en inglés. Si hay diferencias, vale la [versión en inglés](../../README.md).

## Qué es Kraken

Kraken convierte seis excelentes proyectos de código abierto en **un solo plugin de Claude Code**. Pides con tus palabras y un enrutador elige al especialista correcto: desarrollar software, hacer videos, dibujar diagramas, promocionar un proyecto o dirigir un equipo de agentes de IA.

No copia ni modifica esos proyectos. Viven en `vendor/` como **git submodules**: siempre recibes el trabajo más reciente de sus autores, y cada uno conserva su propia licencia.

## Los tentáculos

|  | Especialista | Pide… | Usa | Licencia |
|---|---|---|---|---|
| <img src="../../assets/icons/dev.svg" width="28" alt=""> | `kraken-dev` | apps, funciones, correcciones, pruebas, revisiones | Superpowers | MIT |
| <img src="../../assets/icons/video.svg" width="28" alt=""> | `kraken-video` | videos demo, explicativos, subtítulos, clips verticales | HyperFrames · OpenMontage · yt-dlp | Apache-2.0 · AGPL-3.0 · Unlicense |
| <img src="../../assets/icons/diagram.svg" width="28" alt=""> | `kraken-diagramas` | arquitectura, diagramas de flujo, líneas de tiempo, gráficos | diagram-design | MIT |
| <img src="../../assets/icons/marketing.svg" width="28" alt=""> | `kraken-marketing` | guiones de lanzamiento, posts, campañas | video + diagramas | — |
| <img src="../../assets/icons/ops.svg" width="28" alt=""> | `kraken-operacoes` | equipos de agentes de IA con metas y presupuesto | Paperclip | MIT |

## Cómo funciona

<p align="center"><img src="../../assets/architecture.svg" alt="Cómo Kraken enruta un pedido" width="100%"></p>

1. Un **hook de SessionStart** carga una breve tabla de orquestación en cada sesión de Claude Code.
2. Claude analiza **cada petición** y decide qué herramientas necesita: ninguna, una o varias. Nunca tienes que nombrar la herramienta. Anuncia el plan en una línea, por ejemplo:
   > Plan: kraken-dev (sitio de la panadería) → kraken-video (video de lanzamiento)
3. Cada especialista maneja la herramienta real (el flujo de Superpowers, la CLI de HyperFrames, un pipeline de OpenMontage…), pregunta antes de cualquier gasto y revisa el resultado antes de darlo por terminado. Un catálogo relaciona unos 70 tipos de petición con la skill, el pipeline o el agente exacto.

Las preguntas rápidas reciben respuesta directa; crear cualquier cosa, aunque sea pequeña, pasa por `kraken-dev`.

### Agentes que trabajan solos

| Agente | Hace |
|---|---|
| `kraken-pesquisa` | lee un proyecto o la web y trae hechos con fuente |
| `kraken-render` | ejecuta renders y pipelines de video largos |
| `kraken-revisor` | revisa el código con ojos nuevos antes de fusionar |
| `kraken-qa-visual` | revisa fotogramas y capturas buscando defectos visuales |
| `kraken-redator` | escribe posts y guiones a partir de un brief aprobado |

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

Los archivos propios de Kraken usan la licencia MIT. Cada proyecto de abajo pertenece a sus autores y conserva su propia licencia; Kraken solo lo referencia como submodule. Los detalles, incluida la nota sobre la AGPL de OpenMontage, están en [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).

- [Superpowers](https://github.com/obra/superpowers) — MIT
- [HyperFrames](https://github.com/heygen-com/hyperframes) — Apache-2.0
- [OpenMontage](https://github.com/OpenMontageInc/OpenMontage) — AGPL-3.0
- [Paperclip](https://github.com/paperclipai/paperclip) — MIT
- [diagram-design](https://github.com/cathrynlavery/diagram-design) — MIT
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — Unlicense

## Seguridad

Kraken nunca guarda claves de API en el repositorio. Las claves viven en archivos `.env` locales que git ignora, los scripts nunca las muestran y un escaneo de secretos se ejecuta en local (`scripts/scan-secrets.sh`) y en CI. ¿Encontraste una vulnerabilidad? Usa **Private vulnerability reporting**: consulta [SECURITY.md](../../SECURITY.md).

## Aviso legal

Kraken es un proyecto comunitario independiente, **sin afiliación** con los autores de los proyectos anteriores, HeyGen ni Anthropic, y sin su respaldo. Algunas herramientas pueden usar APIs de pago: las claves y los costos son tuyos, y los agentes de Kraken preguntan antes de gastar. Usa yt-dlp solo para contenido que tengas derecho a descargar.

---

<p align="center"><img src="../../assets/kraken-logo.svg" width="64" alt=""></p>

Las contribuciones son bienvenidas: lee [CONTRIBUTING.md](../../CONTRIBUTING.md). Los pull requests van a la rama `homo`.

---
name: kraken-diagramas
description: Use quando o usuário pedir um diagrama, desenho de arquitetura, fluxograma, sequência, modelo de dados, timeline, organograma ou gráfico editorial.
---

# kraken-diagramas — diagramas com diagram-design

1. Invoque a skill `diagram-design:diagram-design` (instalada pelo setup) e siga-a.
   Ela tem 54 tipos de diagrama e gera um HTML autocontido com SVG.
2. Na primeira vez em um projeto, a skill pede para ajustar o guia de estilo
   (cores e fontes da marca). Faça isso com o usuário em vez de usar o padrão e
   salve como perfil com `diagram-design:profile`, para reutilizar depois.
3. Salve na pasta do projeto do usuário (sugestão: `docs/diagramas/`).
4. Para README, slides ou posts, exporte com os scripts da própria skill
   (`export_svg.py`, `export_png.py`).
5. Tem um arquivo pronto? Redesenhe com `diagram-design:import-mermaid`,
   `diagram-design:import-drawio`, `diagram-design:import-excalidraw` ou
   `diagram-design:import-plantuml`. Exportar: `diagram-design:export-diagram`.
6. Diagrama de um código existente: leia o código antes de desenhar e mostre só
   o que existe de verdade.

Diagrama para virar vídeo (animação, explicativo)? Entregue o SVG ao `kraken-video`.

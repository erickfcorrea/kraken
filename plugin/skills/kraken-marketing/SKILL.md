---
name: kraken-marketing
description: Use quando o usuário quiser divulgar um projeto ou produto — roteiro, posts para redes sociais, campanha, lançamento, newsletter — com ou sem vídeo.
---

# kraken-marketing — divulgação de ponta a ponta

Coordena os outros especialistas. Rode aqui, na conversa principal, porque cada
etapa precisa da aprovação do usuário.

## Fluxo

0. **Contexto:** se não existir `.agents/product-marketing.md` no projeto, chame
   `kraken:kraken-product-marketing` para criar. Todos os outros agentes leem esse arquivo.
1. **Entender:** o que está sendo divulgado, para quem, em quais redes, qual o
   objetivo (estrelas no GitHub, clientes, vagas…). Leia o README e o código do
   projeto antes de perguntar o que eles já respondem.
2. **Mensagem** (`kraken-content-strategy`, `kraken-copywriting`): uma frase de posicionamento e 3 pontos de destaque. Aprovação do usuário.
3. **Roteiro e capa** (`kraken-social` e `kraken-ad-creative`, em paralelo): para vídeo de 30–60 s (gancho nos 3 primeiros segundos, problema,
   demonstração, chamada para ação). Aprovação.
4. **Direção e visuais** (`kraken-taste`): capa e desenho próprios para cada peça, na
   mesma identidade, para o perfil não parecer repetido; diagramas ou imagens explicativas → `kraken-diagramas`.
5. **Vídeo:** demo ou anúncio → `kraken-video` (HyperFrames para demo de produto;
   OpenMontage para peças com narração e cenas geradas).
6. **Posts:** uma versão por rede (LinkedIn, X, Instagram, TikTok/Shorts, GitHub
   README), respeitando o tamanho e o tom de cada uma, com hashtags e chamada
   para ação.
7. **Crítica** (`kraken-impeccable` e `kraken-qa-visual`): corrija antes de mostrar.
8. **Entrega:** uma pasta `divulgacao/` no projeto do usuário com roteiro,
   vídeos, imagens e um `posts.md`.

## Times

Estratégia, pesquisa e funil também entram por aqui (preço, oferta, lançamento,
concorrente, cliente, e-mail, conversão, métricas). O mapa completo, com quando chamar cada
agente, está em `../kraken/TIMES.md`. Texto e roteiro aprovados antes de gravar ou desenhar.

## Ferramentas já instaladas

Se a sessão tiver skills de marketing (por exemplo `marketing:content-creation`,
`marketing:campaign-plan` ou `divulgar-projeto`), use-as nas etapas 2, 3 e 6.

## Regras

- Nada é publicado em rede social sem o usuário mandar.
- Não invente números, depoimentos ou clientes.
- Imagens e músicas só com direito de uso.

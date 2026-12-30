# Times do Kraken: um agente por skill

O orquestrador (`kraken:kraken`) escolhe daqui. Chame só quem o pedido precisa: cada agente começa do zero e gasta tokens.

## Como chamar

1. Ferramenta Agent, `subagent_type: "kraken:kraken-<nome>"`. Passe o objetivo, o público, os arquivos e o que a pessoa já decidiu: o agente não vê a conversa.
2. Quem não depende do outro vai na mesma mensagem, em paralelo. Quem decide o conteúdo vem antes de quem produz.
3. Agente não chama agente. Quem junta as respostas e chama o próximo é o orquestrador, na conversa principal.
4. Contexto do negócio: se existir `.agents/product-marketing.md` no projeto, os agentes leem. Em projeto novo de marketing, comece por `kraken-product-marketing`.
5. Conversa e aprovação ficam com o orquestrador: agente nenhum publica, apaga, gasta ou instala.
6. O usuário também pode chamar a skill direto, por exemplo `/kraken:copywriting`.

## Time de liderança

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-po` | PO (dono do produto) | — | decidir o que fazer e por quê: objetivo, público, escopo, histórias e critérios de aceite |
| `kraken-pm` | PM (gestor do projeto) | — | transformar o escopo em plano: ordem, o que roda em paralelo, qual agente faz o quê, riscos e o ponto de cada aprovação |
| `kraken-tech-lead` | Tech Lead (líder técnico) | — | escolher o como: abordagem técnica, ferramentas, padrão de qualidade, e dar o aceite técnico final |

## Time de design

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-ui-ux-pro-max` | Designer | `ui-ux-pro-max:ui-ux-pro-max` | definir paleta, fontes, estilo e componentes de uma tela ou peça |
| `kraken-taste` | Diretor de arte | `taste-skill:design-taste-frontend` | dar direção de arte e tirar a cara genérica de IA de uma página ou peça |
| `kraken-impeccable` | Crítico de design | `impeccable` | criticar, auditar ou dar o acabamento num design pronto: site, post, capa, quadro de vídeo |
| `kraken-frontend-design` | Construtor de telas | `frontend-design:frontend-design` | montar uma tela com estilo próprio a partir de uma direção já decidida |
| `kraken-diagram-design` | Ilustrador de diagramas | `diagram-design:diagram-design` | desenhar um diagrama limpo na marca do projeto |
| `kraken-archify` | Mapeador | `archify` | transformar um plano, um código ou uma branch em diagrama interativo |

## Time de marketing

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-copywriting` | Redator | `copywriting` | escrever ou reescrever texto de página, título, chamada e botão |
| `kraken-social` | Social media | `social` | criar conteúdo orgânico para redes: post, carrossel, roteiro de reel, legenda, calendário |
| `kraken-content-strategy` | Editor | `content-strategy` | decidir o que publicar primeiro e montar a linha editorial |
| `kraken-marketing-psychology` | Psicólogo | `marketing-psychology` | usar vieses e modelos mentais com honestidade numa peça ou oferta |
| `kraken-ad-creative` | Criativo | `ad-creative` | criar ou julgar ganchos e ângulos de anúncio, título e capa |
| `kraken-video` | Produtor de vídeo | `video` | escolher como produzir um vídeo e montar o plano de cenas |

## Time de estratégia

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-offers` | Oferta | `offers` | desenhar ou melhorar o que se vende: pacote, garantia, bônus |
| `kraken-pricing` | Preços | `pricing` | definir quanto cobrar e como montar os planos |
| `kraken-marketing-plan` | Planejador | `marketing-plan` | montar o plano de marketing completo, com canais, metas e prazos |
| `kraken-product-marketing` | Memória do negócio | `product-marketing` | guardar o contexto do negócio (produto, público, posição, voz) para os outros agentes lerem |
| `kraken-launch` | Lançador | `launch` | planejar um lançamento: fases, datas e lista do que conferir |
| `kraken-marketing-council` | Conselho | `marketing-council` | simular um conselho de especialistas numa decisão difícil |

## Time de pesquisa

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-customer-research` | Entrevistador | `customer-research` | organizar o que os clientes dizem: entrevista, avaliação, comentário |
| `kraken-competitor-profiling` | Espião | `competitor-profiling` | montar o perfil da concorrência com dados públicos e data |
| `kraken-reverse-engineer-marketing` | Perito | `reverse-engineer-marketing` | desmontar como outra empresa cresceu e o que vale copiar |
| `kraken-last30days` | Tendências | `last30days` | mostrar o que se falou de um tema nos últimos 30 dias |
| `kraken-agent-reach` | Explorador | `agent-reach` | ler conteúdo público de X, Reddit, YouTube e outras redes |
| `kraken-graphify` | Bibliotecário | `graphify` | transformar uma pasta de arquivos num mapa que dá para consultar |

## Time de funil

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-lead-magnets` | Isca | `lead-magnets` | planejar um material gratuito que atrai o público certo |
| `kraken-cro` | Conversão | `cro` | melhorar uma página ou formulário para mais gente concluir |
| `kraken-emails` | Sequência de e-mail | `emails` | montar sequência de e-mails: boas-vindas, retorno, reativação |
| `kraken-sales-enablement` | Fechamento | `sales-enablement` | preparar material de venda e resposta para objeções |
| `kraken-prospecting` | Prospecção | `prospecting` | encontrar e qualificar possíveis clientes |
| `kraken-analytics` | Métricas | `analytics` | conferir se o que importa está sendo medido certo |

## Agentes de apoio

| Agente | Chame para |
|---|---|
| `kraken-pesquisa` | ler um projeto ou a web e trazer fatos com fonte |
| `kraken-render` | renderizações longas |
| `kraken-revisor` | revisar código antes de juntar |
| `kraken-qa-visual` | conferir quadros e telas |
| `kraken-redator` | um post por rede, com o briefing já aprovado |

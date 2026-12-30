# A equipe do Kraken: 12 cargos, um Diretor

O usuário fala só com o Diretor. O Diretor é a conversa principal, com a skill `kraken:kraken`:
ele passa a tarefa para cada cargo, recebe a entrega e leva para o próximo. Nada vai ao ar sem o ok do usuário.

## Os cargos, na ordem em que o trabalho anda

| Nº | Cargo | Titular | Faz | Entrega |
|---|---|---|---|---|
| 1 | **Espião** | `kraken-competitor-profiling` | acha o ponto fraco dos concorrentes e o que o cliente pede e eles não entregam | tabela de concorrentes, com prova |
| 2 | **Estrategista** | `kraken-offers` | monta a oferta em cima do que os outros não entregam | oferta com até 3 promessas |
| 3 | **Copywriter** | `kraken-copywriting` | transforma a oferta em anúncio | texto do anúncio e roteiro para gravar |
| 4 | **Editor** | `kraken-editor` | corta os erros do vídeo que o usuário gravou no celular | vídeo cortado e transcrição |
| 5 | **Motion designer** | `kraken-motion` | coloca as animações e as legendas | vídeo animado, pronto para render |
| 6 | **Social media** | `kraken-social` | planeja a semana inteira | calendário de segunda a domingo, com legendas |
| 7 | **Designer de carrossel** | `kraken-carrossel` | transforma a pauta em posts prontos | imagens numeradas |
| 8 | **Designer de página** | `kraken-frontend-design` | monta o site | página em rascunho |
| 9 | **TI** | `kraken-ti` | prepara domínio, hospedagem e pagamento | passo a passo de ir ao ar e de voltar atrás |
| 10 | **Gestor de tráfego** | `kraken-trafego` | monta a campanha e mostra o que funciona, o que travou e onde se perde dinheiro | campanha pronta e leitura dos números |
| 11 | **Comercial** | `kraken-comercial` | deixa pronta a resposta de cada cliente | respostas para copiar |
| 12 | **Diretor** | `kraken:kraken` | fala com o usuário, passa as tarefas e pede o ok | o trabalho inteiro, conferido |

Entre o Copywriter e o Editor, quem trabalha é o usuário: ele grava o vídeo no celular, com o roteiro na mão.

## Como o Diretor chama

1. Ferramenta Agent, `subagent_type: "kraken:kraken-<nome>"`. Passe o objetivo, o público, os arquivos e o que a pessoa já decidiu: o agente não vê a conversa.
2. O titular faz o trabalho do cargo. O apoio entra quando o pedido precisa daquele detalhe.
3. Quem não depende do outro vai na mesma mensagem, em paralelo: Social media com Designer de página, por exemplo.
4. Agente não chama agente. Quem recebe e passa adiante é sempre o Diretor.
5. Conversa e aprovação ficam com o Diretor: agente nenhum publica, apaga, gasta ou instala.
6. Contexto do negócio: se existir `.agents/product-marketing.md` no projeto, os agentes leem. Em projeto novo de marketing, comece por `kraken-product-marketing`.
7. O usuário também pode chamar a skill direto, por exemplo `/kraken:copywriting`.

## Como o trabalho passa de um para o outro

A equipe deixa tudo na pasta `.agents/equipe/` do projeto. É ela que faz outro chat continuar de onde este parou.

- `quadro.md`: uma linha por cargo com a situação (a fazer, fazendo, pronto, esperando o ok, não precisa) e o que falta decidir.
- `NN-cargo.md`: a entrega de cada um, por exemplo `01-espiao.md` e `02-estrategista.md`. Vídeo e imagem ficam na pasta deles; aqui vai o caminho.

O Diretor grava os arquivos e passa o caminho da pasta para o próximo cargo. Não guarde ali senha, chave nem dado
pessoal de cliente, e não coloque a pasta no git sem o usuário pedir.

## 1. Espião

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-competitor-profiling` | Espião | `competitor-profiling` | montar o perfil da concorrência com dados públicos e data |
| `kraken-customer-research` | Entrevistador | `customer-research` | organizar o que os clientes dizem: entrevista, avaliação, comentário |
| `kraken-reverse-engineer-marketing` | Perito | `reverse-engineer-marketing` | desmontar como outra empresa cresceu e o que vale copiar |
| `kraken-last30days` | Tendências | `last30days` | mostrar o que se falou de um tema nos últimos 30 dias |
| `kraken-agent-reach` | Explorador | `agent-reach` | ler conteúdo público de X, Reddit, YouTube e outras redes |
| `kraken-pesquisa` | Pesquisador | — | ler um projeto ou a web e trazer fatos com fonte |

## 2. Estrategista

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-offers` | Estrategista | `offers` | desenhar ou melhorar o que se vende: pacote, garantia, bônus |
| `kraken-pricing` | Preços | `pricing` | definir quanto cobrar e como montar os planos |
| `kraken-product-marketing` | Memória do negócio | `product-marketing` | guardar o contexto do negócio (produto, público, posição, voz) para os outros agentes lerem |
| `kraken-marketing-plan` | Planejador | `marketing-plan` | montar o plano de marketing completo, com canais, metas e prazos |
| `kraken-launch` | Lançador | `launch` | planejar um lançamento: fases, datas e lista do que conferir |
| `kraken-marketing-psychology` | Psicólogo | `marketing-psychology` | usar vieses e modelos mentais com honestidade numa peça ou oferta |
| `kraken-marketing-council` | Conselho | `marketing-council` | simular um conselho de especialistas numa decisão difícil |

## 3. Copywriter

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-copywriting` | Copywriter | `copywriting` | escrever ou reescrever texto de página, título, chamada e botão |
| `kraken-ad-creative` | Criativo | `ad-creative` | criar ou julgar ganchos e ângulos de anúncio, título e capa |
| `kraken-emails` | Sequência de e-mail | `emails` | montar sequência de e-mails: boas-vindas, retorno, reativação |
| `kraken-lead-magnets` | Isca | `lead-magnets` | planejar um material gratuito que atrai o público certo |
| `kraken-redator` | Redator de posts | — | um post por rede, com o briefing já aprovado |

## 4. Editor

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-editor` | Editor | — | cortar um vídeo gravado pelo usuário: tirar erro, pausa e repetição |
| `kraken-video` | Produtor de vídeo | `video` | escolher como produzir um vídeo e montar o plano de cenas |

## 5. Motion designer

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-motion` | Motion designer | `hyperframes:hyperframes` | colocar animações, títulos e legendas num vídeo já cortado |
| `kraken-render` | Renderizador | — | renderizações longas |

## 6. Social media

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-social` | Social media | `social` | criar conteúdo orgânico para redes: post, carrossel, roteiro de reel, legenda, calendário |
| `kraken-content-strategy` | Editor | `content-strategy` | decidir o que publicar primeiro e montar a linha editorial |

## 7. Designer de carrossel

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-carrossel` | Designer de carrossel | — | entregar carrossel, post único e capa em imagem |
| `kraken-diagram-design` | Ilustrador de diagramas | `diagram-design:diagram-design` | desenhar um diagrama limpo na marca do projeto |

## 8. Designer de página

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-frontend-design` | Designer de página | `frontend-design:frontend-design` | montar uma tela com estilo próprio a partir de uma direção já decidida |
| `kraken-ui-ux-pro-max` | Designer | `ui-ux-pro-max:ui-ux-pro-max` | definir paleta, fontes, estilo e componentes de uma tela ou peça |
| `kraken-taste` | Diretor de arte | `taste-skill:design-taste-frontend` | dar direção de arte e tirar a cara genérica de IA de uma página ou peça |
| `kraken-cro` | Conversão | `cro` | melhorar uma página ou formulário para mais gente concluir |

## 9. TI

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-ti` | TI | — | preparar hospedagem, domínio, pagamento e a lista do que conferir |
| `kraken-archify` | Mapeador | `archify` | transformar um plano, um código ou uma branch em diagrama interativo |
| `kraken-graphify` | Bibliotecário | `graphify` | transformar uma pasta de arquivos num mapa que dá para consultar |
| `kraken-revisor` | Revisor de código | — | revisar código com olhar novo antes de juntar |

## 10. Gestor de tráfego

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-trafego` | Gestor de tráfego | — | montar campanha paga e dizer o que funciona, o que travou e onde se perde dinheiro |
| `kraken-analytics` | Métricas | `analytics` | conferir se o que importa está sendo medido certo |

## 11. Comercial

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-comercial` | Comercial | — | deixar pronta a resposta de cada cliente |
| `kraken-sales-enablement` | Fechamento | `sales-enablement` | preparar material de venda e resposta para objeções |
| `kraken-prospecting` | Prospecção | `prospecting` | encontrar e qualificar possíveis clientes |

## 12. Diretor

O Diretor é a própria conversa. O gabinete ajuda a decidir antes e a conferir depois.

| Agente | Papel | Skill | Chame para |
|---|---|---|---|
| `kraken-po` | PO (dono do produto) | — | decidir o que fazer e por quê: objetivo, público, escopo, histórias e critérios de aceite |
| `kraken-pm` | PM (gestor do projeto) | — | transformar o escopo em plano: ordem, o que roda em paralelo, qual agente faz o quê, riscos e o ponto de cada aprovação |
| `kraken-tech-lead` | Tech Lead (líder técnico) | — | escolher o como: abordagem técnica, ferramentas, padrão de qualidade, e dar o aceite técnico final |
| `kraken-impeccable` | Crítico de design | `impeccable` | criticar, auditar ou dar o acabamento num design pronto: site, post, capa, quadro de vídeo |
| `kraken-qa-visual` | Conferente de imagem | — | conferir quadros e telas |

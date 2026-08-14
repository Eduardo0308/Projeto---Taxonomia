# Fala guiada - Reunião de Arquitetura (30 min)

## Objetivo da conversa

Alinhar contexto, premissas e decisões de arquitetura antes de fechar a modelagem de dados da Taxonomia.

## Bloco 1 - Abertura e objetivo (2 min)

Fala sugerida:

"O objetivo desta reunião é validar se estamos modelando a Taxonomia com o contexto completo, para evitar decisão de banco desconectada da estratégia de modernização."

Mensagem-chave:

- não estamos discutindo apenas tabela
- estamos validando aderência da modelagem ao contexto do programa

## Bloco 2 - Contexto de negócio e problema atual (5 min)

Fala sugerida:

"Hoje temos dependência do legado FileNet para armazenamento documental e metadados em DB2 interno da ferramenta. Esse cenário gera lock-in, custo de licença e atritos de evolução com Azure."

"A modernização busca reduzir essa dependência sem perder governança, rastreabilidade e segurança documental."

Mensagem-chave:

- o problema não é só técnico, é também risco de continuidade e custo
- o desenho novo precisa suportar convivência com legado durante transição

## Bloco 3 - Fontes de verdade adotadas (3 min)

Fala sugerida:

"Para evitar viés de análise, usamos três fontes de verdade combinadas: documento funcional canônico, histórias de Jira e protótipos de tela, além das decisões consolidadas da Gestão de Conteúdo Corporativo (GCC)."

Mensagem-chave:

- decisão baseada em evidência cruzada
- sem isso, a modelagem tende a ficar incompleta

## Bloco 4 - Correlação com a modernização GCC (7 min)

Fala sugerida:

"A Taxonomia precisa seguir a mesma lógica arquitetural do GCC: separação entre metadados e conteúdo binário, integração por Interface de Programação de Aplicações (API), idempotência e rastreabilidade ponta a ponta."

"Além disso, a assinatura digital é externa ao Taxonomia: quem assina é o sistema ASDI. No contexto de modernização do GCC, o ASDI integra com DocuSign e aplica carimbo de tempo do relógio atômico do Observatório Nacional."

Mensagem-chave:

- Taxonomia não assina documento
- Taxonomia precisa registrar evidência de assinatura
- base64 deve ser trânsito de integração, não armazenamento definitivo

## Bloco 5 - Decisão de modelagem proposta (8 min)

Fala sugerida:

"A proposta é manter um único modelo lógico corporativo, com dois recortes internos: configuração da taxonomia e operação documental."

"No núcleo, a classificação versionada passa a governar metadados e associações. Na operação, o documento referencia a versão válida da classificação e mantém status, auditoria, origem e assinatura."

Mensagem-chave:

- um único modelo evita divergência entre parametrização e uso real
- rastreabilidade documento-versão-classificação vira padrão

## Bloco 6 - Pontos de decisão para o arquiteto (3 min)

Fala sugerida:

"Temos quatro decisões que precisam de validação arquitetural para fechar a DDL final."

Checklist de decisão:

1. `codigo_icor` fica na classificação base ou na versão?
2. estados finais da configuração: rascunho, validado, publicado e inativo?
3. jornada e API serão catálogos internos ou sincronizados externamente?
4. política de retenção da evidência de assinatura: metadados mínimos ou payload ampliado?

## Bloco 7 - Fechamento e encaminhamento (2 min)

Fala sugerida:

"Se houver concordância com esse direcionamento, seguimos para DDL unificada final e massa de homologação já aderente ao modelo único e ao fluxo de assinatura externa."

Saída esperada da reunião:

- validação do direcionamento arquitetural
- definição dos pontos em aberto
- autorização para detalhar implementação física

## Perguntas de segurança para condução

Use estas perguntas para manter a conversa no trilho:

1. "Estamos confortáveis em tratar assinatura como integração externa e não como responsabilidade do Taxonomia?"
2. "Há alguma exigência regulatória que mude nossa política de retenção da evidência de assinatura?"
3. "A convivência FileNet e plataforma modernizada exige mais algum marcador no modelo de armazenamento?"
4. "Podemos fechar a regra de publicação de versão como pré-condição para uso operacional?"

## Materiais de apoio

- [One pager executivo do estudo](one-pager-estudo-taxonomia.md)
- [Modelo lógico unificado](../arquitetura/modelo-logico-configuracao-taxonomia-unificado.md)
- [Correlação GCC x Taxonomia](../arquitetura/correlacao-gcc-taxonomia-modernizacao.md)
# Taxonomia - Página-mãe

## Visão geral

O Taxonomia está em processo de modernização para melhorar a gestão das classificações documentais, a experiência de uso e a governança do domínio.

A solução deve permitir consulta, manutenção, auditoria e evolução controlada das classificações, com uma interface mais clara e uma base técnica mais consistente.

## Objetivo desta página

Concentrar a entrada principal da documentação do projeto e organizar os materiais por tema, facilitando leitura executiva, acompanhamento de decisões e expansão futura no Confluence.

## Entrada recomendada para leitura e apresentação

- [Indice de leitura e apresentacao](indice-apresentacao-taxonomia.md)

## Fonte da verdade

Documento funcional canônico:

- [Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc](produto/Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc)

Resumo de apoio:

- [Fonte da verdade - Taxonomia](produto/fonte-da-verdade-taxonomia.md)

## Escopo atual

- modernização da experiência de usuário
- documentação do produto e do domínio
- decisões arquiteturais em ADRs
- apoio à quebra de épico e histórias
- consolidação de regras de classificação por metadados (produto, processo, ICOR e contexto)
- consolidação da arquitetura técnica, governança de dados e operação por ADRs

## Estrutura da documentação

### 1. Visão executiva

- [Indice de leitura e apresentacao](indice-apresentacao-taxonomia.md)
- [Resumo executivo do sistema](produto/resumo-executivo-taxonomia.md)
- [One pager executivo do estudo](produto/one-pager-estudo-taxonomia.md)

### 2. Produto

- [Fonte da verdade - Taxonomia](produto/fonte-da-verdade-taxonomia.md)
- [Épico e histórias](produto/jira-epico-historias-taxonomia.md)
- [Sugestão de quebra do épico](produto/sugestao-quebra-epico-taxonomia.md)

### 3. Arquitetura e decisões

- [Índice de ADRs](adr/README.md)
- [Diagramas para criação do banco](arquitetura/diagramas-banco-taxonomia.md)
- [ADR-0001 - Arquitetura modular e desacoplada do Taxonomia](adr/adr-0001-arquitetura-modular-taxonomia.md)
- [ADR-0002 - Backend padrão com Java e Spring Boot](adr/adr-0002-backend-java-spring-boot-taxonomia.md)
- [ADR-0003 - Padrão de experiência de usuário para manutenção da taxonomia](adr/adr-0003-experiencia-usuario-taxonomia.md)
- [ADR-0004 - Governança de dados, auditoria e versionamento](adr/adr-0004-governanca-dados-taxonomia.md)
- [ADR-0005 - Modelo unico e fronteiras de dominio](adr/adr-0005-modelo-unico-fronteiras-dominio-taxonomia.md)
- [ADR-0006 - Politica de versionamento e publicacao da classificacao](adr/adr-0006-versionamento-publicacao-classificacao-taxonomia.md)
- [ADR-0007 - Estrategia de catalogos mestres e integracoes](adr/adr-0007-catalogos-mestres-integracoes-taxonomia.md)
- [ADR-0008 - Evidencia de assinatura digital e carimbo temporal](adr/adr-0008-evidencia-assinatura-carimbo-temporal-taxonomia.md)
- [ADR-0009 - Idempotencia e reconciliacao legado x moderno](adr/adr-0009-idempotencia-reconciliacao-legado-moderno-taxonomia.md)
- [ADR-0010 - Politica de retencao e descarte de dados](adr/adr-0010-retencao-descarte-dados-taxonomia.md)
- [ADR-0011 - Exclusao logica e bloqueios de integridade](adr/adr-0011-exclusao-logica-bloqueios-integridade-taxonomia.md)
- [ADR-0012 - Observabilidade e SLOs das integracoes criticas](adr/adr-0012-observabilidade-slos-integracoes-taxonomia.md)

### 4. Referências visuais

- [Protótipos de tela](produto/Imagens)

## Pontos ainda em aberto

- definição detalhada da persistência e do banco de dados
- contratos técnicos finais de integração
- fluxos de publicação, versionamento e governança operacional
- detalhamento de arquitetura física e componentes de infraestrutura

## Próximos documentos a incluir quando houver informação suficiente

- arquitetura detalhada da solução
- persistência e modelagem de dados
- integrações internas e externas
- segurança e permissões
- observabilidade e operação (refinamento dos rascunhos de ADR)

## Critério de uso desta página

Esta página deve funcionar como ponto de entrada para leitura executiva e navegação entre as páginas filhas, sem concentrar detalhes técnicos ainda não confirmados.
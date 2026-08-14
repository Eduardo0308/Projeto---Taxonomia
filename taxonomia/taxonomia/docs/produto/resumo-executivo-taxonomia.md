# Resumo executivo - Taxonomia

## Objetivo do sistema

O Taxonomia é o componente responsável por centralizar a gestão das classificações documentais da PGDC, dando suporte à padronização, governança e manutenção dos cadastros usados na organização de documentos.

## Problema que resolve

A solução atual precisa evoluir para uma experiência mais clara, com menos dependência operacional, mais rastreabilidade e maior controle sobre as classificações e suas relações com outros elementos do domínio.

## O que o sistema entrega

- cadastro e manutenção de classificações documentais
- organização hierárquica em árvore
- gerenciamento de dados gerais, metadados e associações
- histórico e auditoria das alterações
- controle de status, versão e configuração
- integração com produtos, processos, jornadas, canais e APIs
- rastreabilidade da assinatura digital realizada externamente pelo sistema ASDI, com integração DocuSign no fluxo GCC e carimbo temporal do Observatório Nacional

## Diretrizes funcionais da classificação

Com base no documento oficial de estratégia da taxonomia, a classificação é orientada por contexto e metadados, considerando principalmente:

- escopo pessoal, negócio e organização
- vínculo com cliente (id_cliente)
- vínculo com produto e processo
- tipo documental (ICOR/tipo_documento)
- contexto complementar de conta, agência e canal

O processo deve permitir refinamento contínuo das regras de classificação, com apoio de tabela de classificação para auditoria e ajuste.

Como diretriz de manutenção, categorias devem permanecer estáveis e a evolução deve ocorrer majoritariamente no nível de tipos documentais.

## Metadados e status relevantes

O documento de referência traz uma tabela de metadados para armazenamento no repositório corporativo, com campos obrigatórios e opcionais.

Entre os campos estruturais relevantes estão:

- ID_Produto
- Código_Processo
- Código_Documento (ICOR)
- ID_Cliente
- Código_Status_Documento
- ID_Documento
- Titulo_Documento
- Canal

Também há um conjunto de códigos de status para o ciclo de vida documental (por exemplo: 0, 1, 2, 3, 8, 9, 10, 11, 12, 13, 18, 19 e 20), que deve orientar validações funcionais e regras de governança.

O documento oficial também prevê a possibilidade de evolução futura das regras para modelos de aprendizado de máquina, mantendo a fase atual baseada em regras explícitas de negócio.

## Leitura dos protótipos

Os prints indicam uma aplicação com foco em produtividade operacional e clareza de navegação:

- painel lateral para explorar a árvore de classificação
- área central para edição e visualização dos dados
- etapas guiadas para criação e revisão
- resumo lateral com indicadores e associações
- ações explícitas para salvar, validar e publicar

## Diretriz funcional

A modernização deve preservar a rastreabilidade do domínio e reduzir atrito entre consulta, manutenção e publicação, sem perder o controle de governança já esperado pelo negócio.

No fluxo operacional, o Taxonomia deve registrar e consultar evidências de assinatura digital emitidas externamente, sem assumir a responsabilidade de assinar documentos.

## Documentos relacionados

- [Fonte da verdade - Taxonomia](fonte-da-verdade-taxonomia.md)
- [Épico e histórias](jira-epico-historias-taxonomia.md)
- [Sugestão de quebra do épico](sugestao-quebra-epico-taxonomia.md)
- [Lista de ADRs](../adr/README.md)
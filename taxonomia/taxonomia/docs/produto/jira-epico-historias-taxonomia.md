# Jira - Épico e Histórias (texto pronto para colar)

Data: 2026-07-29
Base: proposta de quebra do épico de taxonomia

## 1) Épico (bloco pronto)

### Título
Gestão de Taxonomia de Conteúdo - Entrega incremental de API, segurança, auditoria e telas

### Tipo
Épico

### Descrição
Como área de Gestão de Conteúdo, quero evoluir a taxonomia documental em entregas menores e independentes,para reduzir risco de implementação, acelerar homologação e garantir governança de dados (produto, processo e ICOR).

### Objetivo
Entregar capacidade de manutenção de taxonomia de forma incremental, com backend padronizado, controle de acesso, auditoria e interfaces de parametrização.

### Benefício de negócio
- Menor lead time por história
- Redução de bloqueios entre frontend e backend
- Homologação progressiva com o negócio
- Menor risco de regressão em produção

### Escopo (inclui)
- Contrato canônico da Interface de Programação de Aplicações (API) para entidades de taxonomia
- Segurança base com autenticação e autorização por perfil
- Auditoria e soft delete padronizados
- CRUD backend para Produto, Processo e ICOR
- Telas de consulta e manutenção para Produto, Processo e ICOR
- Integração ponta a ponta (End-to-End, E2E) com validação de regras cruzadas

### Escopo (não inclui)
- Migração de legado fora do domínio de taxonomia
- Novas entidades além de Produto, Processo e ICOR nesta fase
- Mudanças em fluxos externos não dependentes de taxonomia

### Dependências
- Definição e aprovação do contrato de API
- Disponibilidade do provedor de identidade corporativo
- Ambiente para testes de integração

### Riscos principais
- Divergência de contrato entre times
- Atraso em autorização/perfil de acesso
- Regras cruzadas de ativo/inativo não validadas cedo

### Indicadores executivos sugeridos
- percentual de histórias concluídas por onda
- volume de itens homologados por sprint
- quantidade de bloqueios abertos x resolvidos
- lead time médio por história

### Definição de pronto (DoD)
- Critérios de aceite da história atendidos
- Testes unitários e integração executados
- Evidências de homologação anexadas
- Logs e auditoria validados
- Documentação de API atualizada (quando aplicável)

---

## 2) Histórias (blocos prontos)

## TAX-01 - Contrato canônico de API de Taxonomia

### Tipo
História

### Descrição
Como time consumidor e provedor da taxonomia,
quero um contrato canônico de API para Produto, Processo e ICOR,
para eliminar ambiguidade de payload, validações e códigos de retorno.

### Critérios de aceite (resumidos)
- Especificação OpenAPI publicada para Produto, Processo e ICOR
- Campos obrigatórios, regras de validação e erros padronizados documentados
- Paginação, filtros e ordenação definidos no contrato
- Contrato aprovado por times frontend e backend

### Resultado esperado
Base única para integração, com redução de retrabalho entre equipes.

### Dependências
- Nenhuma

## TAX-02 - Segurança base no microsserviço

### Tipo
História técnica

### Descrição
Como plataforma,
quero implementar autenticação OAuth2/OIDC e autorização por perfil no microsserviço,
para garantir acesso somente a usuários/sistemas autorizados.

### Critérios de aceite (resumidos)
- Endpoints protegidos por token válido
- Permissões por perfil aplicadas por operação (consulta, incluir, alterar, inativar)
- Respostas 401/403 padronizadas
- Evidências de teste de acesso autorizado e não autorizado

### Resultado esperado
Conformidade de acesso e redução de risco operacional.

### Dependências
- TAX-01

## TAX-03 - Auditoria e soft delete padronizados

### Tipo
História técnica

### Descrição
Como governança de dados,
quero trilha de auditoria e exclusão lógica padronizadas,
para garantir rastreabilidade e conformidade operacional.

### Critérios de aceite (resumidos)
- Inclusão, alteração e inativação registram usuário, data e hora
- Exclusão física bloqueada para registros vinculados
- Consulta permite filtrar ativos/inativos
- Logs técnicos e funcionais disponíveis para rastreio

### Resultado esperado
Maior governança e rastreabilidade das mudanças.

### Dependências
- TAX-01

## TAX-04 - CRUD backend de Produto

### Tipo
História

### Descrição
Como Gestor de Conteúdo,
quero manter Produtos via API (criar, consultar, atualizar, ativar/inativar),
para suportar a parametrização da taxonomia.

### Critérios de aceite (resumidos)
- Endpoints CRUD de Produto disponíveis conforme contrato
- Unicidade de código validada
- Bloqueio de exclusão física para produto vinculado
- Retornos de sucesso/erro padronizados

### Resultado esperado
Primeira entrega funcional do núcleo da taxonomia.

### Dependências
- TAX-01, TAX-02, TAX-03

## TAX-05 - CRUD backend de Processo

### Tipo
História

### Descrição
Como Gestor de Conteúdo,
quero manter Processos via API (criar, consultar, atualizar, ativar/inativar),
para associar processos de negócio à taxonomia documental.

### Critérios de aceite (resumidos)
- Endpoints CRUD de Processo disponíveis conforme contrato
- Unicidade de código e nome validada
- Bloqueio de exclusão física para processo vinculado
- Retornos padronizados e auditoria aplicada

### Resultado esperado
Expansão controlada da cobertura funcional com reaproveitamento de padrões.

### Dependências
- TAX-01, TAX-02, TAX-03

## TAX-06 - CRUD backend de ICOR

### Tipo
História

### Descrição
Como Gestor de Conteúdo,
quero manter ICORs via API (criar, consultar, atualizar, ativar/inativar),
para padronizar classificação e indexação documental.

### Critérios de aceite (resumidos)
- Endpoints CRUD de ICOR disponíveis conforme contrato
- Regra de unicidade e padrão de código ICOR validados
- Bloqueio de exclusão física para ICOR vinculado
- Retornos padronizados e auditoria aplicada

### Resultado esperado
Consolidação da base de classificação documental.

### Dependências
- TAX-01, TAX-02, TAX-03

## TAX-07 - Tela de consulta de Produtos

### Tipo
História

### Descrição
Como Gestor de Conteúdo,
quero consultar Produtos em tela com filtros,
para localizar rapidamente registros de parametrização.

### Critérios de aceite (resumidos)
- Listagem com código, nome, status e última atualização
- Filtros por código, nome e status
- Paginação e ordenação ativas
- Mensagens de erro/sucesso exibidas de forma padrão

### Resultado esperado
Visibilidade operacional rápida para apoio à decisão.

### Dependências
- TAX-04

## TAX-08 - Tela de manutenção de Produtos

### Tipo
História

### Descrição
Como Gestor de Conteúdo,
quero incluir, editar e ativar/inativar Produtos em tela,
para manter a base de parametrização atualizada sem intervenção técnica.

### Critérios de aceite (resumidos)
- Inclusão e edição com validação de campos obrigatórios
- Ativação/inativação conforme regras de negócio
- Controle de acesso por perfil aplicado na UI
- Persistência refletida imediatamente na consulta

### Resultado esperado
Autonomia operacional para manutenção de produtos.

### Dependências
- TAX-04, TAX-07

## TAX-09 - Tela de consulta e manutenção de Processos

### Tipo
História

### Descrição
Como Gestor de Conteúdo,
quero consultar e manter Processos em tela,
para permitir administração centralizada das regras de classificação.

### Critérios de aceite (resumidos)
- Consulta com filtros, paginação e ordenação
- Inclusão, edição e ativação/inativação de Processo
- Validações de obrigatoriedade e unicidade refletidas na UI
- Mensagens e comportamento alinhados ao padrão de Produto

### Resultado esperado
Padronização da gestão de processos com menor dependência técnica.

### Dependências
- TAX-05, TAX-07, TAX-08

## TAX-10 - Tela de consulta e manutenção de ICOR

### Tipo
História

### Descrição
Como Gestor de Conteúdo,
quero consultar e manter ICORs em tela,
para garantir governança sobre códigos de classificação documental.

### Critérios de aceite (resumidos)
- Consulta com filtros por código ICOR, descrição e status
- Inclusão, edição e ativação/inativação de ICOR
- Validações de obrigatoriedade e padrão de código refletidas na UI
- Disponibilização apenas de ICOR ativo para novas associações

### Resultado esperado
Governança completa dos códigos de classificação.

### Dependências
- TAX-06, TAX-07, TAX-08

## TAX-11 - Integração E2E e regras cruzadas

### Tipo
História técnica

### Descrição
Como plataforma,
quero validar integração ponta a ponta entre APIs e telas,
para garantir consistência das regras cruzadas entre Produto, Processo e ICOR.

### Critérios de aceite (resumidos)
- Cenários E2E cobrindo cadastro, edição e inativação das 3 entidades
- Regra "somente ativos para novas associações" validada
- Regra de bloqueio de exclusão física para vinculados validada
- Evidências de homologação com negócio anexadas

### Resultado esperado
Redução de risco de inconsistências antes da ampliação de escopo.

### Dependências
- TAX-08, TAX-09, TAX-10

---

## 3) Ordem sugerida de execução

1. TAX-01
2. TAX-02 e TAX-03 (paralelo)
3. TAX-04 e TAX-07
4. TAX-08
5. TAX-05 e TAX-06
6. TAX-09 e TAX-10
7. TAX-11

## 4) Observação para cadastro no Jira

Para histórias técnicas (TAX-02, TAX-03, TAX-11), usar componente técnico e anexar evidências de teste/observabilidade. Para histórias funcionais, manter ligação direta ao épico e validar aceite com representante de negócio de Gestão de Conteúdo.

Sugestão de gestão executiva: registrar avanço por ondas (base, expansão, consolidação) para facilitar acompanhamento em comitês.

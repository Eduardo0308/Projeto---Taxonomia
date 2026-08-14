# Sugestão de quebra de histórias - Épico Taxonomia

Data: 2026-07-29
Base analisada: GEPLF-11867, GEPLF-11868, GEPLF-11869, GEPLF-11870

## Diagnóstico rápido

As histórias atuais estão grandes e com muito acoplamento entre:
- tela (consulta + manutenção)
- regras de negócio
- segurança e autorização
- auditoria e logs
- integração frontend x microsserviço

Isso aumenta o risco de bloqueio, dificulta testes e atrasa homologações parciais.

## Critério de fatiamento sugerido
# Sugestão executiva de quebra de histórias - Épico Taxonomia

Data: 2026-07-29
Base analisada: GEPLF-11867, GEPLF-11868, GEPLF-11869, GEPLF-11870

## Contexto

As histórias atuais concentram escopo amplo e heterogêneo em poucos itens. Esse formato tende a:
- alongar prazos de entrega
- aumentar risco de bloqueios entre equipes
- dificultar homologações parciais com o negócio

## Diretriz de fatiamento

- histórias menores, com objetivo único e mensurável, com 1 objetivo funcional principal por história
- entregas incrementais que gerem valor visível ao negócio
- dependências explícitas para reduzir retrabalho
- prioridade em capacidades transversais para destravar o restante do backlog
- evitar misturar CRUD completo + segurança + auditoria na mesma entrega
- permitir demonstração incremental para o negócio


## Proposta de backlog quebrado

| ID sugerido | História sugerida | Origem | Justificativa da quebra | Dependências |
|---|---|---|---|---|
| TAX-01 | Definir contrato canônico de API para taxonomia (Produto, Processo, ICOR) | GEPLF-11870 | Reduz retrabalho nas telas e elimina ambiguidade de payload/campos obrigatórios | Nenhuma |
| TAX-02 | Implementar segurança base (OAuth2/OIDC + autorização por perfil) no microsserviço | GEPLF-11870 | Requisito transversal citado em todas as histórias; melhor entregar uma vez e reutilizar | TAX-01 |
| TAX-03 | Implementar trilha de auditoria e soft delete padronizados | GEPLF-11867, 11868, 11869, 11870 | Auditoria aparece em todos os fluxos; separar evita repetição e inconsistências | TAX-01 |
| TAX-04 | CRUD de Produto no microsserviço (com regras de unicidade e status) | GEPLF-11867, GEPLF-11870 | Entrega vertical de backend para liberar tela de Produto sem esperar as demais entidades | TAX-01, TAX-02, TAX-03 |
| TAX-05 | CRUD de Processo no microsserviço (com regras de unicidade e status) | GEPLF-11868, GEPLF-11870 | Mesmo racional de Produto; diminui risco de história gigante de "CRUD geral" | TAX-01, TAX-02, TAX-03 |
| TAX-06 | CRUD de ICOR no microsserviço (com regras de unicidade e status) | GEPLF-11869, GEPLF-11870 | Permite validar particularidades de ICOR sem bloquear outras entidades | TAX-01, TAX-02, TAX-03 |
| TAX-07 | Tela de consulta de Produtos (filtros, paginação, ordenação) | GEPLF-11867 | Consulta costuma ter menor risco e gera valor rápido para validação do negócio | TAX-04 |
| TAX-08 | Tela de manutenção de Produtos (incluir, editar, ativar/inativar, validações) | GEPLF-11867 | Separa ciclo de cadastro do ciclo de listagem, reduz tamanho e risco de regressão | TAX-04, TAX-07 |
| TAX-09 | Tela de consulta e manutenção de Processos | GEPLF-11868 | Pode ser uma história única se houver reaproveitamento de componentes da tela de Produto | TAX-05, TAX-07, TAX-08 |
| TAX-10 | Tela de consulta e manutenção de ICOR | GEPLF-11869 | Mesma estratégia de reaproveitamento para reduzir custo de frontend | TAX-06, TAX-07, TAX-08 |
| TAX-11 | Integração E2E e validação de regras cruzadas (ativos/inativos, associações) | GEPLF-11867, 11868, 11869, 11870 | Fecha lacunas entre entidades e garante comportamento consistente ponta a ponta | TAX-08, TAX-09, TAX-10 |

## Ordem recomendada (MVP)

1. TAX-01
2. TAX-02 e TAX-03 (em paralelo)
3. TAX-04 e TAX-07
4. TAX-08
5. TAX-05 e TAX-06
6. TAX-09 e TAX-10
7. TAX-11

## Benefícios esperados

- Menor lead time por história
- Menor chance de bloqueio entre frontend e backend
- Homologação progressiva com o negócio
- Risco técnico diluído em entregas menores

## Ajustes rápidos nas histórias atuais (antes de quebrar no Jira)

- GEPLF-11870 tem critério potencialmente duplicado: "criação" e "inclusão" de registros.
- GEPLF-11867/11868/11869 repetem regras transversais (segurança, auditoria, logs); ideal mover para histórias técnicas compartilhadas (TAX-02 e TAX-03).
- Todas marcam "Não há riscos e dependências"; recomenda-se explicitar dependências reais de autenticação, autorização e contratos de API.

## Recomendação de governança

- formalizar marcos de decisão por onda de entrega (backend base, telas, validação integrada)
- acompanhar indicadores simples por sprint: entregas concluídas, bloqueios e itens homologados
- manter riscos e dependências atualizados no Jira para transparência executiva

## Referência
 [GEPLF-11460] Implementar Gestão de Taxonomia de Documentos (Criação e Manutenção de Telas) - Jira Software
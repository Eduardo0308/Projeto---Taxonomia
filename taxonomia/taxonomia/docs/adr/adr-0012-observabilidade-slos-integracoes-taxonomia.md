---
title: "ADR-0012: Observabilidade e SLOs das integrações críticas"
status: "Proposed"
date: "2026-08-14"
authors: "Antonio Joao Schwartz Soares"
tags: ["observability", "decision", "slo", "integration", "taxonomia"]
supersedes: ""
superseded_by: ""
---

# ADR-0012: Observabilidade e SLOs das integrações críticas

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

O Taxonomia depende de integrações para fluxo documental e evidência de assinatura. Sem observabilidade padronizada, incidentes demoram a ser detectados e resolvidos.

A observabilidade deve seguir os padrões de OpenTelemetry, utilizando instrumentação e telemetria padronizadas. O Dyntrace será utilizado para a construção de dashboards, acompanhamento de indicadores e monitoramento operacional.

**Restrições determinantes:**
- **CTX-001**: Necessidade de monitorar disponibilidade e latência de integrações
- **CTX-002**: Necessidade de correlacionar falhas por correlation_id
- **CTX-003**: Necessidade de alertas acionáveis por severidade
- **CTX-004**: Necessidade de métricas para melhoria contínua
- **CTX-005**: Necessidade de aderência ao padrão corporativo de OpenTelemetry
- **CTX-006**: Necessidade de centralizar dashboards e monitoramento no Dyntrace

## Decisão

Definir baseline de observabilidade para integrações críticas com:

- instrumentação baseada em OpenTelemetry
- exportação de traces, métricas e logs conforme os padrões definidos para a plataforma
- dashboards e monitoramento operacional construídos no Dyntrace
- SLO por fluxo (disponibilidade e latência)
- logs estruturados com correlation_id
- métricas de sucesso, erro, timeout e retry
- alertas por violação de SLO e crescimento de fila

## Consequências

### Positivas

- **POS-001**: Reduz tempo médio de detecção de incidente
- **POS-002**: Reduz tempo médio de resolução
- **POS-003**: Melhora previsibilidade operacional
- **POS-004**: Gera base objetiva para priorização de melhoria

### Negativas

- **NEG-001**: Exige investimento em instrumentação
- **NEG-002**: Pode aumentar custo de armazenamento de logs/métricas
- **NEG-003**: Requer governança de alertas para evitar ruído
- **NEG-004**: Demanda manutenção contínua de dashboards

## Alternativas Consideradas

### Monitoramento apenas por logs manuais

- **ALT-001**: **Descrição**: investigar incidentes sob demanda sem SLO definido
- **ALT-002**: **Motivo de Rejeição**: baixa capacidade de detecção proativa

### SLO apenas de infraestrutura

- **ALT-003**: **Descrição**: medir somente disponibilidade técnica de servidor
- **ALT-004**: **Motivo de Rejeição**: não reflete qualidade do fluxo de negócio

## Notas de Implementação

- **IMP-001**: Publicar painel por fluxo crítico (classificação, assinatura, armazenamento)
- **IMP-002**: Definir SLO e orçamento de erro por jornada
- **IMP-003**: Instrumentar serviços e integrações com OpenTelemetry
- **IMP-004**: Construir dashboards, alertas e visões operacionais no Dyntrace
- **IMP-005**: Padronizar logging estruturado com mascaramento de dados sensíveis
- **IMP-006**: Critério de sucesso: reduzir MTTR em pelo menos 30% após instrumentação

## Referências

- **REF-001**: Correlação GCC x Taxonomia - modernização
- **REF-002**: ADR-0001 - Arquitetura modular e desacoplada do Taxonomia
- **REF-003**: ADR-0009 - Idempotência e reconciliação legado x moderno

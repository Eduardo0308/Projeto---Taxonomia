---
title: "ADR-0007: Estratégia de catálogos mestres e integrações"
status: "Proposed"
date: "2026-08-14"
authors: "Antonio Joao Schwartz Soares"
tags: ["architecture", "decision", "integration", "master-data", "taxonomia"]
supersedes: ""
superseded_by: ""
---

# ADR-0007: Estratégia de catálogos mestres e integrações

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

O modelo da Taxonomia depende de catálogos como Produto, Processo, Jornada, Tipo Documento(ICOR), Canal e Integrações. Ainda não está formalmente definido se esses catálogos serão internos ou sincronizados de sistemas mestres externos.

**Restrições determinantes:**
- **CTX-001**: Evitar divergência entre valores de tela e valores corporativos
- **CTX-002**: Suportar indisponibilidade temporária de sistemas externos
- **CTX-003**: Preservar rastreabilidade da origem de cada catálogo
- **CTX-004**: Garantir uso apenas de registros ativos em novas associações

## Decisão

Adotar estratégia híbrida com responsabilidade explícita por catálogo:

- catálogos corporativos com fonte externa devem ser sincronizados
- catálogos de governança local permanecem internos

Toda sincronização deve registrar origem, data de carga, status e versão de referência.

## Consequências

### Positivas

- **POS-001**: Reduz inconsistências de domínio entre sistemas
- **POS-002**: Mantém flexibilidade para evolução por catálogo
- **POS-003**: Facilita rastreabilidade de origem dos dados
- **POS-004**: Permite estratégia de contingência em falhas externas

### Negativas

- **NEG-001**: Aumenta complexidade operacional de sincronização
- **NEG-002**: Exige monitoramento de jobs e filas
- **NEG-003**: Demanda regras de resolução de conflito
- **NEG-004**: Pode introduzir latência de atualização

## Alternativas Consideradas

### Todos os catálogos internos

- **ALT-001**: **Descrição**: gerir localmente todos os catálogos sem sincronização
- **ALT-002**: **Motivo de Rejeição**: cria alto risco de desalinhamento corporativo

### Todos os catálogos externos em tempo real

- **ALT-003**: **Descrição**: resolver tudo por consulta online em APIs externas
- **ALT-004**: **Motivo de Rejeição**: eleva acoplamento e risco de indisponibilidade

## Notas de Implementação

- **IMP-001**: Definir matriz de responsabilidade por catálogo
- **IMP-002**: Versionar carga de sincronização e registrar origem
- **IMP-003**: Bloquear nova associação para itens inativos
- **IMP-004**: Critério de sucesso: divergência entre catálogo local e mestre abaixo de 1% por ciclo

## Referências

- **REF-001**: Modelo lógico unificado do Taxonomia
- **REF-002**: Correlação GCC x Taxonomia - modernização
- **REF-003**: Jira - épico e histórias

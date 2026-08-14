---
title: "ADR-0009: Idempotência e reconciliação legado x moderno"
status: "Proposed"
date: "2026-08-14"
authors: "Antonio Joao Schwartz Soares"
tags: ["architecture", "decision", "idempotency", "migration", "taxonomia"]
supersedes: ""
superseded_by: ""
---

# ADR-0009: Idempotência e reconciliação legado x moderno

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

Durante a convivência entre legado e plataforma modernizada, eventos de retry e reprocessamento podem gerar duplicidade ou inconsistências em metadados e vínculos documentais.

**Restrições determinantes:**
- **CTX-001**: Operações de escrita crítica devem ser idempotentes
- **CTX-002**: Reprocessamentos não podem gerar efeitos colaterais duplicados
- **CTX-003**: Deve existir reconciliação entre origem legado e destino moderno
- **CTX-004**: Falhas transitórias devem ter recuperação previsível

## Decisão

Adotar idempotência obrigatória para operações de integração crítica, com correlation ID e trilha de processamento. Definir rotina de reconciliação periódica entre registros de armazenamento legado e moderno.

## Consequências

### Positivas

- **POS-001**: Reduz risco de duplicidade de registro
- **POS-002**: Aumenta resiliência operacional
- **POS-003**: Melhora consistência entre ambientes
- **POS-004**: Facilita auditoria de incidente

### Negativas

- **NEG-001**: Exige desenho de chave idempotente consistente
- **NEG-002**: Aumenta complexidade de processamento assíncrono
- **NEG-003**: Demanda jobs adicionais de reconciliação
- **NEG-004**: Pode elevar custo de observabilidade

## Alternativas Consideradas

### Retry sem idempotência

- **ALT-001**: **Descrição**: repetir chamadas sem controle de chave
- **ALT-002**: **Motivo de Rejeição**: alto risco de duplicidade

### Reconciliação apenas manual

- **ALT-003**: **Descrição**: tratar divergências somente por operação humana
- **ALT-004**: **Motivo de Rejeição**: baixa escalabilidade e alto tempo de resolução

## Notas de Implementação

- **IMP-001**: Exigir correlation_id/idempotency_key nas escritas críticas
- **IMP-002**: Registrar status de processamento por evento
- **IMP-003**: Implementar reconciliação periódica por documento/repositório
- **IMP-004**: Critério de sucesso: taxa de duplicidade menor que 0,1%

## Referências

- **REF-001**: ADR-0011 do GCC (idempotência em operações de escrita)
- **REF-002**: Correlação GCC x Taxonomia - modernização
- **REF-003**: Modelo lógico unificado do Taxonomia

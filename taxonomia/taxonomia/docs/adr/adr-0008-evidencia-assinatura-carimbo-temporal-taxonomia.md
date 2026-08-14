---
title: "ADR-0008: Evidência de assinatura digital e carimbo temporal"
status: "Proposed"
date: "2026-08-14"
authors: "Antonio Joao Schwartz Soares"
tags: ["security", "decision", "signature", "audit", "taxonomia"]
supersedes: ""
superseded_by: ""
---

# ADR-0008: Evidência de assinatura digital e carimbo temporal

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

A assinatura digital é externa ao Taxonomia. O sistema assinador do banco é o ASDI, com integração a DocuSign no contexto GCC, e uso de carimbo de tempo(ASDI) fornecido pelo relógio atômico do Observatório Nacional.

Sem diretriz formal, há risco de armazenamento insuficiente de evidências para auditoria e validação posterior.

**Restrições determinantes:**
- **CTX-001**: Taxonomia não executa assinatura, apenas registra evidência
- **CTX-002**: Rastreabilidade deve cobrir sistema assinador, provedor e carimbo temporal
- **CTX-003**: Estrutura deve suportar validação posterior de integridade
- **CTX-004**: Dados devem atender requisitos de auditoria e compliance

## Decisão

Manter a assinatura digital como é hoje no ecossistema atual.

Persistir evidências de assinatura em entidade dedicada, com campos mínimos obrigatórios:

- Carimbo de Tempo (ASDI) - source: https://confluence.bradesco.com.br:8443/display/GEPLF/ASDI -  (Observatório Nacional) 123 UDP 200.160.7.185
- provedor_assinatura (DocuSign)
- tipo_assinatura (conforme fonte da verdade: GACD, DOCSIGN)
- protocolo_assinatura
- hash_assinado
- data_assinatura
- fonte_carimbo_tempo (Observatório Nacional)
- status_validacao

Observação de aderência à fonte da verdade: no documento exportado do Confluence, a tabela de metadados de exemplo descreve `Tipo_assinatura` com os valores `GACD,DOCSIGN`.

O Taxonomia deve tratar indisponibilidade de assinatura como evento de integração, com reprocessamento controlado.

## Consequências

### Positivas

- **POS-001**: Fortalece trilha de auditoria do processo documental
- **POS-002**: Facilita verificação de integridade e não repúdio
- **POS-003**: Clarifica fronteira de responsabilidade entre sistemas
- **POS-004**: Reduz risco de questionamento regulatório

### Negativas mas necessárias (Trade-off)

- **NEG-001**: Exige armazenamento adicional de metadados técnicos
- **NEG-002**: Aumenta necessidade de mascaramento/proteção de campos sensíveis
- **NEG-003**: Demanda governança de retenção específica
- **NEG-004**: Requer tratamento de eventos de falha de integração

## Alternativas Consideradas

### Armazenar apenas status final da assinatura

- **ALT-001**: **Descrição**: manter apenas aprovado/rejeitado no documento
- **ALT-002**: **Motivo de Rejeição**: insuficiente para auditoria detalhada

### Delegar toda evidência a sistemas externos

- **ALT-003**: **Descrição**: não guardar evidência no Taxonomia
- **ALT-004**: **Motivo de Rejeição**: quebra rastreabilidade local necessária

## Notas de Implementação

- **IMP-001**: Modelar tax_assinatura_documento com chaves de correlação
- **IMP-002**: Indexar protocolo_assinatura e documento_id
- **IMP-003**: Definir política de retenção de payload vs metadado
- **IMP-004**: Critério de sucesso: 100% dos documentos assinados com evidência completa rastreável

## Referências

- **REF-001**: Fonte da verdade - Taxonomia
- **REF-002**: Correlação GCC x Taxonomia - modernização
- **REF-003**: Modelo lógico unificado do Taxonomia

---
title: "ADR-0006: Política de versionamento e publicação da classificação"
status: "Proposed"
date: "2026-08-14"
authors: "Antonio Joao Schwartz Soares"
tags: ["architecture", "decision", "versioning", "taxonomy", "governance"]
supersedes: ""
superseded_by: ""
---

# ADR-0006: Política de versionamento e publicação da classificação

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

As telas e o estudo funcional indicam fluxo com rascunho, validação e publicação de versão. Sem política formal, há risco de publicações concorrentes e perda de rastreabilidade.

**Restrições determinantes:**
- **CTX-001**: Suportar ciclo rascunho -> validado -> publicado -> inativo
- **CTX-002**: Garantir uma única versão publicada por classificação
- **CTX-003**: Preservar histórico completo por versão
- **CTX-004**: Evitar mudança retroativa em versão publicada

## Decisão

Adotar política de versionamento com estados controlados e regras de transição.

Cada classificação pode ter várias versões, mas apenas uma versão publicada ativa por vez. Versões publicadas são imutáveis, exceto por inativação com trilha de auditoria.

## Consequências

### Positivas

- **POS-001**: Reduz ambiguidade sobre qual regra está vigente
- **POS-002**: Fortalece governança de mudança
- **POS-003**: Facilita auditoria regulatória
- **POS-004**: Melhora previsibilidade para integrações

### Negativas

- **NEG-001**: Exige fluxo operacional mais rigoroso
- **NEG-002**: Pode aumentar tempo entre edição e publicação
- **NEG-003**: Demanda validações adicionais em backend
- **NEG-004**: Exige desenho claro de tratamento de exceções

## Alternativas Consideradas

### Atualização direta sem versão

- **ALT-001**: **Descrição**: editar classificação em linha sem snapshots de versão
- **ALT-002**: **Motivo de Rejeição**: inviabiliza rastreio histórico confiável

### Múltiplas versões publicadas simultaneamente

- **ALT-003**: **Descrição**: permitir várias versões ativas por classificação
- **ALT-004**: **Motivo de Rejeição**: gera conflito de regra em tempo de uso

## Notas de Implementação

- **IMP-001**: Restringir versão publicada única por classificação via regra de negócio e constraint
- **IMP-002**: Bloquear edição de versão publicada
- **IMP-003**: Registrar publicado_em, publicado_por e justificativa
- **IMP-004**: Critério de sucesso: toda consulta operacional resolve exatamente uma versão vigente

## Referências

- **REF-001**: ADR-0004 - Governança de dados, auditoria e versionamento
- **REF-002**: Modelo lógico unificado do Taxonomia
- **REF-003**: Protótipos de tela (versão/publicação)

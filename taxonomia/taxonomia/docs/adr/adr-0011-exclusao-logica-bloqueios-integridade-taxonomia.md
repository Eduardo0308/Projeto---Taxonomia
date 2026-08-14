---
title: "ADR-0011: Exclusão lógica e bloqueios de integridade"
status: "Proposed"
date: "2026-08-14"
authors: "Antonio Joao Schwartz Soares"
tags: ["architecture", "decision", "integrity", "lifecycle", "taxonomia"]
supersedes: ""
superseded_by: ""
---

# ADR-0011: Exclusão lógica e bloqueios de integridade

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

Entidades de classificação e associação são referência para histórico e operação. Exclusão física sem critério pode quebrar rastreabilidade e consistência relacional, além da exigência jurídica de manter os documentos armazenados segundo normas do Banco Central do Brasil e o prazo de prescrição do Código Civil.

**Restrições determinantes:**
- **CTX-001**: Preservar consistência histórica
- **CTX-002**: Evitar quebra de vínculos documentais
- **CTX-003**: Suportar governança de inativação/reativação
- **CTX-004**: Manter experiência de uso segura nas telas

## Decisão

Adotar exclusão lógica como padrão para entidades com vínculo histórico ou operacional. Exclusão física fica restrita a cadastros sem dependências, sob política controlada.

Novas associações devem aceitar apenas itens ativos. Itens inativos permanecem consultáveis para trilha histórica.

## Consequências

### Positivas

- **POS-001**: Preserva integridade referencial e histórica
- **POS-002**: Reduz risco de perda de contexto de auditoria
- **POS-003**: Mantém rastreabilidade em cenários de revisão
- **POS-004**: Evita efeitos colaterais em processos dependentes

### Negativas

- **NEG-001**: Aumenta volume de dados ativos/inativos
- **NEG-002**: Exige filtros adicionais em consultas
- **NEG-003**: Demanda regras claras de reativação
- **NEG-004**: Pode gerar percepção de complexidade na interface

## Alternativas Consideradas

### Exclusão física ampla

- **ALT-001**: **Descrição**: permitir exclusão definitiva em todas as entidades
- **ALT-002**: **Motivo de Rejeição**: compromete integridade e auditoria

### Bloqueio total sem inativação

- **ALT-003**: **Descrição**: impedir qualquer remoção/inativação
- **ALT-004**: **Motivo de Rejeição**: inviabiliza manutenção evolutiva do domínio

## Notas de Implementação

- **IMP-001**: Adotar campos de status/ativo em entidades mestres
- **IMP-002**: Implementar regras de bloqueio de exclusão com mensagem explicativa
- **IMP-003**: Garantir que consultas operacionais usem apenas itens ativos
- **IMP-004**: Critério de sucesso: zero quebra de referência por ação de manutenção

## Referências

- **REF-001**: ADR-0004 - Governança de dados, auditoria e versionamento
- **REF-002**: Jira - épico e histórias
- **REF-003**: Modelo lógico unificado do Taxonomia

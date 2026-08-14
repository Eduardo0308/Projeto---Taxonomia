---
title: "ADR-0005: Modelo único e fronteiras de domínio"
status: "Proposed"
date: "2026-08-14"
authors: "Antonio Joao Schwartz Soares"
tags: ["architecture", "domain", "decision", "taxonomia", "model"]
supersedes: ""
superseded_by: ""
---

# ADR-0005: Modelo único e fronteiras de domínio

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

O estudo da Taxonomia evoluiu com dois recortes complementares: configuração da classificação e operação documental com seus metadados. O risco identificado é criar modelos separados que se desalinhem com o tempo.

Também há necessidade de alinhamento com GCC para manter rastreabilidade de ponta a ponta entre regra de negócio, tela e persistência.

**Restrições determinantes:**
- **CTX-001**: Evitar duplicidade de regras entre cadastro e operação
- **CTX-002**: Garantir rastreabilidade entre classificação publicada e documento operacional
- **CTX-003**: Preservar aderência aos princípios de modernização GCC
- **CTX-004**: Permitir evolução incremental sem quebrar consistência histórica

## Decisão

Adotar um único modelo lógico corporativo para a Taxonomia, com fronteiras de domínio explícitas em dois recortes internos:

- recorte de configuração e governança da taxonomia
- recorte operacional de documento e integração com repositório

As fronteiras devem ser tratadas como separação de responsabilidade dentro do mesmo modelo, e não como bancos ou modelos independentes.

## Consequências

### Positivas

- **POS-001**: Reduz divergência entre parametrização e uso real em produção
- **POS-002**: Facilita auditoria ponta a ponta
- **POS-003**: Permite governança unificada de evolução de esquema
- **POS-004**: Simplifica comunicação entre negócio, arquitetura e engenharia

### Negativas

- **NEG-001**: Modelo inicial fica mais amplo e exige maior disciplina de desenho
- **NEG-002**: Exige clareza de responsabilidade por recorte
- **NEG-003**: Aumenta necessidade de convenções de nomenclatura
- **NEG-004**: Pode elevar custo inicial de validação com stakeholders

## Alternativas Consideradas

### Dois modelos separados (configuração e operação)

- **ALT-001**: **Descrição**: manter estruturas independentes para cada recorte
- **ALT-002**: **Motivo de Rejeição**: amplia risco de inconsistência semântica e sincronização

### Modelo apenas operacional

- **ALT-003**: **Descrição**: priorizar somente o repositório documental
- **ALT-004**: **Motivo de Rejeição**: não cobre governança e versionamento de classificação

## Notas de Implementação

- **IMP-001**: Definir entidade central de classificação com versão
- **IMP-002**: Garantir vínculo obrigatório entre documento e classificacao_versao
- **IMP-003**: Separar histórico e auditoria por contexto
- **IMP-004**: Critério de sucesso: 100% dos fluxos de tela mapeados para entidades do modelo único

## Referências

- **REF-001**: Modelo lógico unificado do Taxonomia
- **REF-002**: Correlação GCC x Taxonomia - modernização
- **REF-003**: Avaliação da modelagem de dados frente às fontes de verdade

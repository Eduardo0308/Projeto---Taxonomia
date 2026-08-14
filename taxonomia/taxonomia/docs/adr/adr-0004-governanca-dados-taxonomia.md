---
title: "ADR-0004: Governança de dados, auditoria e versionamento"
status: "Proposed"
date: "2026-07-31"
authors: "Antonio João Schwartz Soares"
tags: ["governance", "data", "decision", "audit", "versioning", "taxonomia"]
supersedes: ""
superseded_by: ""
---

# ADR-0004: Governança de dados, auditoria e versionamento

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

A taxonomia é um ativo de governança. Alterações em classificações impactam organização documental, rastreabilidade e consistência operacional.

O sistema precisa preservar histórico, controlar inativação e garantir visibilidade sobre quem alterou o quê, quando e por qual motivo.

A estratégia funcional da nova taxonomia também define metadados estruturais e ciclo de status documental, exigindo aderência explícita entre classificação, auditoria e persistência dos dados.

**Restrições determinantes:**
- **CTX-001**: Necessidade de rastreabilidade completa das alterações
- **CTX-002**: Necessidade de evitar perda de histórico ao atualizar registros
- **CTX-003**: Necessidade de controlar exclusões e inativações de forma segura
- **CTX-004**: Necessidade de suportar auditoria para uso operacional e de governança

## Decisão

Adotar um padrão de governança de dados que inclua auditoria de alterações, versionamento de registros, inativação controlada e preservação de histórico.

O sistema deve tratar exclusão física de forma restrita, conforme legislação vigente, ou inexistente para itens de taxonomia relevantes, priorizando inativação e rastreabilidade.

A governança deve incorporar a tabela de metadados e o ciclo de status documental como artefatos de controle operacional, para garantir consistência entre classificação e armazenamento.

Como regra de manutenção da taxonomia, categorias devem ser estáveis e mudanças estruturais devem ocorrer preferencialmente no nível de tipos documentais.

Essa decisão estabelece que qualquer mudança relevante em uma classificação deve ser passível de auditoria e recuperação de contexto histórico.

## Consequências

### Positivas

- **POS-001**: Aumenta a confiança no uso da taxonomia como referência corporativa
- **POS-002**: Permite auditoria e investigação de mudanças com clareza
- **POS-003**: Reduz risco de perda de histórico útil para governança
- **POS-004**: Apoia conformidade operacional e manutenção segura

### Negativas

- **NEG-001**: Exige disciplina adicional em processos de alteração
- **NEG-002**: Pode aumentar o volume de dados mantidos no sistema
- **NEG-003**: Demanda regras claras para inativação e relacionamento entre registros
- **NEG-004**: Requer atenção na interface para não expor operações destrutivas indevidas

## Alternativas Consideradas

### Exclusão física direta

- **ALT-001**: **Descrição**: Remover o registro definitivamente do armazenamento quando o usuário solicitar exclusão de acordo com a legislação vigente
- **ALT-002**: **Motivo de Rejeição**: Perde histórico e cria risco de inconsistência com usos já propagados da taxonomia

### Sem versionamento de registros

- **ALT-003**: **Descrição**: Atualizar apenas o estado atual, sem preservar versões anteriores
- **ALT-004**: **Motivo de Rejeição**: Reduz capacidade de auditoria e dificulta análise de impacto de mudanças

## Notas de Implementação

- **IMP-001**: Registrar eventos de criação, alteração, inativação e reativação
- **IMP-002**: Preservar metadados de auditoria para rastrear autoria, data/hora e estado do documento
- **IMP-003**: Padronizar validações dos campos estruturais (ID_Produto, Código_Processo, Código_Documento/ICOR, ID_Cliente e Código_Status_Documento)
- **IMP-004**: Bloquear exclusão física para itens com dependências ou relevância histórica
- **IMP-005**: Definir processo formal de manutenção para inclusão/ajuste de tipos documentais com trilha de decisão
- **IMP-006**: Critério de sucesso: conseguir auditar uma alteração do item do início ao fim sem perda de contexto, incluindo mudança de status documental

## Referências

- **REF-001**: Resumo executivo do Taxonomia
- **REF-002**: Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc
- **REF-003**: Sugestão de quebra do épico de taxonomia
- **REF-004**: ADR-0003 - Padrão de experiência de usuário para manutenção da taxonomia
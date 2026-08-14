---
title: "ADR-0010: Política de retenção e descarte de dados"
status: "Proposed"
date: "2026-08-14"
authors: "Antonio Joao Schwartz Soares"
tags: ["governance", "decision", "retention", "compliance", "taxonomia"]
supersedes: ""
superseded_by: ""
---

# ADR-0010: Política de retenção e descarte de dados

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

O modelo unificado inclui histórico, auditoria e evidências de assinatura. Sem política formal, há risco de guardar dados além do necessário ou descartar informação crítica para auditoria.

Para documentos de clientes, deve ser considerada a regra geral de retenção de 5 anos após o encerramento da conta, conforme normas aplicáveis do Banco Central do Brasil. Há, contudo, uma retenção diferenciada de 10 anos para contratos de empréstimos, extratos e microfilmagens de cheques, em razão do prazo de prescrição aplicável previsto no Código Civil.

**Restrições determinantes:**
- **CTX-001**: Cumprir exigências legais e regulatórias aplicáveis
- **CTX-002**: Preservar dados necessários para auditoria e rastreabilidade
- **CTX-003**: Evitar retenção indefinida sem justificativa
- **CTX-004**: Garantir trilha verificável de descarte
- **CTX-005**: Aplicar prazo de retenção conforme a classe e o tipo documental
- **CTX-006**: Impedir descarte durante obrigação legal, auditoria, investigação ou litígio

## Decisão

Definir política de retenção por classe de dado:

- metadados operacionais de documento
- histórico e auditoria de classificação
- histórico e auditoria operacional
- evidência de assinatura digital

Para documentos de clientes, adotar os seguintes prazos mínimos:

| Classe documental | Evento inicial da contagem | Retenção mínima |
| --- | --- | --- |
| Documentos de clientes em geral | Encerramento da conta | 5 anos |
| Contratos de empréstimos | Encerramento da conta ou término da obrigação contratual, conforme regra aplicável | 10 anos |
| Extratos | Encerramento da conta | 10 anos |
| Microfilmagens de cheques | Encerramento da conta ou geração do registro, conforme regra aplicável | 10 anos |

Os prazos devem ser parametrizáveis por tipo documental e não podem ser reduzidos por uma regra genérica de expurgo. Quando houver obrigação legal, auditoria, investigação ou litígio em andamento, o descarte deve ser suspenso até a liberação formal (legal hold).

Toda rotina de descarte deve ser automatizada, auditável e aprovada por segurança/governança.

## Consequências

### Positivas

- **POS-001**: Reduz risco de não conformidade
- **POS-002**: Diminui custo de armazenamento de longo prazo
- **POS-003**: Melhora previsibilidade de ciclo de vida de dados
- **POS-004**: Fortalece governança de acesso e minimização de dados

### Negativas

- **NEG-001**: Exige alinhamento com áreas jurídica e compliance
- **NEG-002**: Pode aumentar complexidade de jobs de expurgo
- **NEG-003**: Risco de descarte indevido se regra estiver incorreta
- **NEG-004**: Necessita monitoramento contínuo de políticas

## Alternativas Consideradas

### Retenção única para todos os dados

- **ALT-001**: **Descrição**: aplicar um prazo padrão único
- **ALT-002**: **Motivo de Rejeição**: ignora criticidade e obrigações específicas por tipo

### Sem descarte planejado

- **ALT-003**: **Descrição**: manter dados indefinidamente
- **ALT-004**: **Motivo de Rejeição**: aumenta custo e risco regulatório

## Notas de Implementação

- **IMP-001**: Definir tabela de políticas por tipo de dado
- **IMP-002**: Criar rotina automatizada de expurgo com dry-run
- **IMP-003**: Registrar log de descarte com aprovação e evidências
- **IMP-004**: Implementar bloqueio de descarte para registros sob legal hold, auditoria, investigação ou litígio
- **IMP-005**: Associar o prazo de retenção ao tipo documental e ao evento inicial de contagem
- **IMP-006**: Critério de sucesso: 100% dos descartes com prazo aplicável validado e trilha auditável

## Referências

- **REF-001**: ADR-0004 - Governança de dados, auditoria e versionamento
- **REF-002**: Modelo lógico unificado do Taxonomia
- **REF-003**: Fonte da verdade - Taxonomia
- **REF-004**: Normas aplicáveis do Banco Central do Brasil e prazo prescricional previsto no Código Civil

---
title: "ADR-0003: Padrão de experiência de usuário para manutenção da taxonomia"
status: "Proposed"
date: "2026-07-31"
authors: "Antonio João Schwartz Soares"
tags: ["ui", "ux", "decision", "taxonomia", "product-design", "maintenance"]
supersedes: ""
superseded_by: ""
---

# ADR-0003: Padrão de experiência de usuário para manutenção da taxonomia

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

Os protótipos do novo Taxonomia mostram uma experiência centrada em navegação lateral por árvore, edição em painel principal e áreas auxiliares para contexto, status e associações.

A interface precisa atender tanto consulta quanto manutenção, sem depender de fluxos confusos ou de excesso de telas para tarefas simples.

Além do layout, a experiência precisa refletir a estratégia funcional de classificação por metadados (produto, processo, ICOR/tipo_documento e contexto de cliente), para que a operação consiga decidir e revisar a categoria documental com previsibilidade.

**Restrições determinantes:**
- **CTX-001**: Necessidade de navegação rápida entre itens da taxonomia
- **CTX-002**: Necessidade de suportar consulta e edição no mesmo contexto de trabalho
- **CTX-003**: Necessidade de reduzir atrito cognitivo para o usuário operacional
- **CTX-004**: Necessidade de manter consistência visual e de interação ao longo do sistema

## Decisão

Adotar um padrão de experiência de usuário baseado em árvore de navegação, painel de edição contextual e resumo lateral de informações.

A interface deve priorizar fluxo contínuo de consulta, edição, validação e salvamento, com ações claramente visíveis e feedback imediato sobre o estado do registro.

Essa decisão estabelece que a experiência deve favorecer produtividade operacional, mantendo a hierarquia visual do domínio como elemento principal de orientação.

## Consequências

### Positivas

- **POS-001**: Facilita localizar e revisar classificações rapidamente
- **POS-002**: Reduz troca de telas para tarefas recorrentes
- **POS-003**: Dá mais contexto ao usuário durante a manutenção
- **POS-004**: Melhora a percepção de controle e previsibilidade na operação

### Negativas

- **NEG-001**: Exige maior cuidado no desenho de componentes reutilizáveis
- **NEG-002**: Pode aumentar complexidade da interface se o contexto lateral for mal utilizado
- **NEG-003**: Demanda validação de usabilidade com usuários-chave
- **NEG-004**: Pode gerar dependência de consistência visual rígida entre telas

## Alternativas Consideradas

### Formulário linear por etapas isoladas

- **ALT-001**: **Descrição**: Separar a manutenção em telas sequenciais, com navegação de próxima/anterior
- **ALT-002**: **Motivo de Rejeição**: Torna a navegação mais lenta e pouco adequada ao trabalho de consulta e ajuste recorrente

### Tela única orientada apenas a formulário

- **ALT-003**: **Descrição**: Exibir todos os campos em um único formulário sem hierarquia visual forte
- **ALT-004**: **Motivo de Rejeição**: Dificulta leitura do contexto e não explora bem a natureza hierárquica da taxonomia

## Notas de Implementação

- **IMP-001**: Manter árvore, editor e resumo contextual visíveis quando possível
- **IMP-002**: Priorizar ações de salvar, validar, cancelar e publicar em posições previsíveis
- **IMP-003**: Exibir status e dependências do item de forma explícita, incluindo metadados centrais (produto, processo, ICOR, canal e vínculo de cliente)
- **IMP-004**: Critério de sucesso: o usuário conseguir localizar, alterar e confirmar um item sem perder o contexto da árvore

## Referências

- **REF-001**: Protótipos visuais da modernização em docs/produto/Imagens
- **REF-002**: Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc
- **REF-003**: Resumo executivo do Taxonomia
- **REF-004**: ADR-0001 - Arquitetura modular e desacoplada do Taxonomia
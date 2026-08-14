---
title: "ADR-0001: Arquitetura modular e desacoplada do Taxonomia"
status: "Proposed"
date: "2026-07-31"
authors: "Antonio João Schwartz Soares"
tags: ["architecture", "decision", "taxonomia", "modularidade", "desacoplamento"]
supersedes: ""
superseded_by: ""
---

# ADR-0001: Arquitetura modular e desacoplada do Taxonomia

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

O Taxonomia está passando por modernização funcional e visual. Os protótipos indicam um fluxo com navegação em árvore, edição orientada por painel e múltiplas áreas de responsabilidade no mesmo produto.

Para sustentar essa evolução sem aumentar o acoplamento entre interfaces, regras de negócio e persistência, a solução precisa preservar limites claros de responsabilidade e permitir evolução incremental por frente de entrega.

**Restrições determinantes:**
- **CTX-001**: Necessidade de evoluir a interface sem reescrever o núcleo de regras a cada mudança visual
- **CTX-002**: Necessidade de separar consulta, manutenção e persistência de forma previsível
- **CTX-003**: Necessidade de reduzir impacto de mudanças em uma parte do sistema sobre as demais
- **CTX-004**: Necessidade de permitir entregas incrementais por módulo e por funcionalidade

## Decisão

Adotar uma arquitetura modular e desacoplada para o Taxonomia, com separação explícita entre apresentação, aplicação, domínio e infraestrutura.

A camada de apresentação deve concentrar navegação, interação e validação de formulário. A camada de aplicação deve coordenar os casos de uso. O domínio deve conter as regras centrais da taxonomia. A infraestrutura deve isolar persistência, integrações e detalhes técnicos.

Essa decisão estabelece que a interface visual não deve conhecer detalhes de persistência, nem a persistência deve influenciar diretamente o fluxo de interação da tela.

## Consequências

### Positivas

- **POS-001**: Maior clareza de responsabilidades entre tela, caso de uso e infraestrutura
- **POS-002**: Menor risco de regressão quando a interface for evoluída
- **POS-003**: Facilita testes isolados por camada e por comportamento
- **POS-004**: Permite implantação incremental de módulos sem acoplamento excessivo

### Negativas

- **NEG-001**: Aumento de estrutura de projeto e número de componentes
- **NEG-002**: Maior disciplina necessária para manter os limites entre camadas
- **NEG-003**: Curva inicial de compreensão maior para quem está acostumado a telas monolíticas
- **NEG-004**: Necessidade de padronização contínua para evitar atalhos de implementação

## Alternativas Consideradas

### Aplicação monolítica orientada a tela

- **ALT-001**: **Descrição**: Concentrar comportamento visual, regra de negócio e acesso a dados em um único fluxo de implementação
- **ALT-002**: **Motivo de Rejeição**: Aumenta acoplamento, dificulta testes e torna a modernização mais arriscada

### Separação parcial apenas entre frontend e backend

- **ALT-003**: **Descrição**: Dividir apenas a interface da API e a interface visual, deixando regras e persistência pouco isoladas
- **ALT-004**: **Motivo de Rejeição**: Mantém dependências internas difusas e tende a repetir o problema em outro nível

## Notas de Implementação

- **IMP-001**: Estruturar o projeto em apresentação, aplicação, domínio e infraestrutura
- **IMP-002**: Evitar acesso direto da interface ao banco ou a regras de negócio internas
- **IMP-003**: Tratar integrações externas por adaptadores ou serviços dedicados
- **IMP-004**: Critério de sucesso: alterar a interface sem alterar o núcleo de regras para mudanças de layout e navegação

## Referências

- **REF-001**: Resumo executivo do Taxonomia
- **REF-002**: Protótipos visuais da modernização em docs/produto/Imagens
- **REF-003**: ADR-0002 - Backend padrão com Java e Spring Boot
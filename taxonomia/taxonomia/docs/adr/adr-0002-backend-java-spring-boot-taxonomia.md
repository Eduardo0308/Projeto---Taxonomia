---
title: "ADR-0002: Backend padrão com Java e Spring Boot"
status: "Proposed"
date: "2026-07-31"
authors: "Antonio João Schwartz Soares"
tags: ["backend", "decision", "java", "spring-boot", "api", "taxonomia"]
supersedes: ""
superseded_by: ""
---

# ADR-0002: Backend padrão com Java e Spring Boot

## Status

**Proposto** | Aceito | Rejeitado | Substituído | Descontinuado

## Contexto

A modernização do Taxonomia exige uma base de backend consistente para suportar consultas, manutenção, validações e integrações de forma previsível.

O sistema precisa oferecer contratos estáveis para a interface e um modelo de implementação que favoreça governança, testabilidade e evolução contínua.

A implementação também deve seguir os padrões corporativos de Tecnologia da Informação (TI) definidos pelo LEAP, squad responsável por estabelecer e disseminar padrões tecnológicos no banco.

**Restrições determinantes:**
- **CTX-001**: Necessidade de padronização técnica para a evolução do produto
- **CTX-002**: Necessidade de apoiar APIs com validação, segurança e documentação clara
- **CTX-003**: Necessidade de manter compatibilidade com o ecossistema corporativo de integração
- **CTX-004**: Necessidade de reduzir custo de manutenção e variação entre squads

## Decisão

Adotar Java como linguagem principal de backend e Spring Boot como framework padrão para o Taxonomia, utilizando Arquitetura Hexagonal conforme os padrões de TI definidos pelo LEAP.

A solução deve expor interfaces (APIs) bem definidas, com o domínio isolado de detalhes externos e a comunicação realizada por portas e adaptadores. A camada de aplicação deve coordenar os casos de uso, enquanto adaptadores devem encapsular persistência, APIs externas, mensageria e demais integrações.

Essa decisão também favorece padronização de validação, tratamento de erro, segurança e observabilidade no mesmo ecossistema tecnológico.

## Consequências

### Positivas

- **POS-001**: Stack amplamente conhecida no ambiente corporativo
- **POS-002**: Facilita construção de APIs robustas e padronizadas
- **POS-003**: Simplifica integração com bibliotecas de validação, segurança e persistência
- **POS-004**: Ajuda a manter previsibilidade técnica entre entregas

### Negativas

- **NEG-001**: Exige disciplina para não concentrar regra de negócio em controladores
- **NEG-002**: Pode aumentar boilerplate se a estrutura não for bem padronizada
- **NEG-003**: Requer governança para evitar divergência entre módulos e equipes
- **NEG-004**: Pode alongar a curva de aprendizado para times menos familiarizados com o stack

## Alternativas Consideradas

### Stack orientada a framework diferente

- **ALT-001**: **Descrição**: Utilizar outra tecnologia de backend para expor as mesmas capacidades do sistema
- **ALT-002**: **Motivo de Rejeição**: Aumentaria a fragmentação de stack e reduziria a aderência ao padrão corporativo esperado

### Backend sem padronização entre times

- **ALT-003**: **Descrição**: Permitir que cada squad escolha a própria stack de backend
- **ALT-004**: **Motivo de Rejeição**: Eleva custo de operação, manutenção e governança

## Notas de Implementação

- **IMP-001**: Padronizar estrutura de pacotes por responsabilidade
- **IMP-002**: Explicitar contratos de API antes da implementação da interface visual
- **IMP-003**: Centralizar validação e tratamento de erro no backend
- **IMP-004**: Implementar portas para casos de uso e interfaces externas, mantendo adaptadores substituíveis
- **IMP-005**: Validar a estrutura da solução contra os padrões de Arquitetura Hexagonal definidos pelo LEAP
- **IMP-006**: Critério de sucesso: novas funcionalidades disponibilizadas por API com contrato estável, testável e domínio independente de tecnologia externa

## Referências

- **REF-001**: ADR-0001 - Arquitetura modular e desacoplada do Taxonomia
- **REF-002**: Resumo executivo do Taxonomia
- **REF-003**: Documentação oficial de Java e Spring Boot
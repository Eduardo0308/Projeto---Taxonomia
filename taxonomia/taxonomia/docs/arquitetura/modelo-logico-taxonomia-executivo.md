# Modelo lógico unificado - Versão executiva

## Objetivo

Apresentar uma visão executiva do modelo de dados do Taxonomia, destacando o que foi decidido, por que foi decidido e quais resultados de governança e operação essa estrutura entrega.

## Decisão estrutural

O Taxonomia adota um único modelo lógico corporativo, com dois recortes internos no mesmo desenho:

- Configuração e governança da taxonomia
- Operação documental e integração com repositório

Essa abordagem elimina a fragmentação entre cadastro da taxonomia e uso da taxonomia no documento real.

## O que o modelo resolve

- Centraliza a entidade de Classificação como núcleo da taxonomia
- Mantém hierarquia de classificação (árvore pai/filho)
- Permite versionamento com rascunho e publicação controlada
- Configura metadados e associações por versão
- Garante rastreabilidade entre configuração publicada e documento operacional
- Mantém histórico e auditoria em toda a jornada

## Visão de alto nível

Objetivo: resumir o fluxo executivo entre configuração da taxonomia e operação documental para comunicação com públicos de negócio e arquitetura.

```mermaid
flowchart LR
    A[Configuracao da Taxonomia] --> B[Classificacao]
    B --> C[Versao Publicada]
    C --> D[Metadados Configurados]
    C --> E[Associacoes: Produto Processo Jornada Canal API]
    C --> F[Documento Operacional]
    F --> G[Status do Documento]
    F --> H[Historico e Auditoria]
```

## Blocos executivos

### 1. Configuração da Taxonomia

Responsável por parametrizar o domínio:

- classificação
- versão
- metadados
- associações
- publicação
- histórico e auditoria de configuração

### 2. Operação Documental

Responsável pelo uso da taxonomia em produção:

- documento
- status documental
- origem e canal de entrada
- cliente
- histórico e auditoria operacional

## Ganhos esperados

- Governança: regras e estrutura com versionamento e trilha de mudança
- Confiabilidade: documento sempre rastreável à versão de classificação usada
- Escalabilidade: evolução de metadados e associações sem quebrar operação
- Transparência: base única para Jira, telas, API e persistência

## Riscos controlados por esse desenho

- divergência entre cadastro da taxonomia e comportamento em produção
- perda de contexto histórico ao publicar alterações
- associações inconsistentes entre Produto, Processo, ICOR e demais dimensões
- dificuldade de auditoria ponta a ponta

## Diretrizes para implementação

1. Garantir uma única versão publicada por classificação por vez.
2. Permitir novas associações somente para entidades ativas.
3. Bloquear exclusão física de entidades com vínculo ou histórico relevante.
4. Registrar evento funcional e evento técnico nas operações críticas.
5. Vincular todo documento a uma versão de classificação válida.

## Referências

- [Modelo lógico unificado detalhado](modelo-logico-configuracao-taxonomia-unificado.md)
- [Diagramas para criação do banco](diagramas-banco-taxonomia.md)
- [Avaliação da modelagem frente às fontes de verdade](avaliacao-modelagem-taxonomia.md)
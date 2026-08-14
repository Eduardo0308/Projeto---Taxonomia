# Taxonomia - One Pager Executivo para Arquitetura

## 1. Objetivo desta apresentação

Consolidar, em uma única visão, o estudo de modernização da Taxonomia para validação arquitetural, com alinhamento ao programa de Gestão de Conteúdo Corporativo (GCC).

## Roteiro da apresentação (aprox. 30 min)

1. Contexto e problema de negócio (5 min)
2. Fontes de verdade consideradas (3 min)
3. Correlação com a modernização GCC e premissas obrigatórias (7 min)
4. Decisão de modelo único e visão executiva da solução (8 min)
5. Pontos em aberto e decisões que precisam do arquiteto (5 min)
6. Próximos passos e encaminhamentos (2 min)

Observação: a modelagem de banco entra após o alinhamento de contexto para reduzir risco de decisões incompletas.

## 2. Contexto de negócio e tecnologia

- O cenário atual utiliza FileNet para armazenamento documental e metadados no DB2 interno da ferramenta.
- Há risco de dependência tecnológica, custo de licença e limitações de desempenho e compatibilidade com o Azure.
- A estratégia corporativa é modernizar a plataforma para reduzir dependência do legado e aumentar escalabilidade, governança e rastreabilidade.
- A assinatura digital é obrigatória no domínio bancário e ocorre fora do Taxonomia, por meio do sistema ASDI.
- No contexto da modernização do GCC, o ASDI integra-se ao serviço DocuSign e utiliza carimbo de tempo do relógio atômico do Observatório Nacional.

## 3. Fontes de verdade consideradas

- Documento funcional canônico da Taxonomia: `Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc`
- Histórias do Jira (épico e fatiamento incremental)
- Protótipos da interface (árvore, manutenção, associações, histórico, auditoria)
- Base de modernização do GCC (ADRs e arquitetura alvo)

## 4. Decisão arquitetural proposta

Adotar **um único modelo lógico** para a solução de Taxonomia, com dois recortes internos no mesmo desenho:

1. Configuração e governança da taxonomia
2. Operação documental, manutenção de metadados e integração com o repositório

Isso evita inconsistência entre parametrização e uso real do documento.

## 5. Direcionadores de modelagem (pontos-chave)

- `tax_classificacao` como núcleo da árvore taxonômica
- versionamento por `tax_classificacao_versao` (rascunho/publicação)
- associações N:N por versão (produto, processo, jornada, canal e API)
- vínculo explícito entre `tax_documento` e `tax_classificacao_versao`
- histórico e auditoria por contexto (configuração e operação)
- evidência de assinatura digital externa (`tax_assinatura_documento`)
- rastreamento de repositório legado/moderno (`tax_documento_armazenamento`, `tax_repositorio_documental`)

## 6. Correlação com a modernização GCC

O estudo de Taxonomia está aderente aos princípios já consolidados no GCC:

- separação entre metadados e arquivo
- evolução orientada a APIs e governança por contratos
- idempotência para escrita crítica e reconciliação em convivência legado/moderno
- observabilidade e auditoria ponta a ponta

## 7. Fluxo executivo simplificado

Objetivo: sintetizar, em uma única visão, como a configuração da taxonomia governa o documento operacional e seus controles de rastreabilidade.

```mermaid
flowchart LR
    A[Configuração da Taxonomia] --> B[Classificação Versionada]
    B --> C[Associações e Metadados]
    C --> D[Documento Operacional]
    D --> E[Status e Auditoria]
    D --> F[Evidência de Assinatura Externa]
    D --> G[Rastreamento de Repositório Legado/Moderno]
```

## 8. Riscos relevantes e mitigação

- Risco: divergência entre regra de tela e regra de persistência.
  Mitigação: modelo único + versionamento + vínculo obrigatório documento-versão.

- Risco: duplicidade/inconsistência em integrações.
  Mitigação: idempotência e reconciliação.

- Risco: perda de rastreabilidade de assinatura.
  Mitigação: entidade dedicada de evidência de assinatura e trilha transacional.

- Risco: lock-in residual de legado.
  Mitigação: abstração de repositório e rastreio de origem/estado de migração.

## 9. Pontos em aberto para validação com Arquitetura

1. `codigo_icor`: deve ficar na entidade de classificação base ou na versão?
2. Domínio final de status de configuração (`rascunho`, `validado`, `publicado`, `inativo`)?
3. Estratégia oficial para catálogos de jornada e API (internos ou sincronizados).
4. Política de retenção da evidência de assinatura (metadado vs payload completo).

## 10. Próximos passos recomendados

1. Fechar os pontos em aberto com Arquitetura e Segurança (autenticação e autorização no Azure).
2. Gerar a DDL unificada final do modelo lógico consolidado após validar a modelagem.
3. Atualizar massa de homologação para cobrir assinatura externa e reconciliação legado/moderno.
4. Definir critérios de aceite arquitetural para avanço à implementação.

## 11. Referências de apoio

- [Modelo lógico unificado](../arquitetura/modelo-logico-configuracao-taxonomia-unificado.md)
- [Versão executiva do modelo lógico](../arquitetura/modelo-logico-taxonomia-executivo.md)
- [Correlação GCC x Taxonomia](../arquitetura/correlacao-gcc-taxonomia-modernizacao.md)
- [Avaliação da modelagem frente às fontes de verdade](../arquitetura/avaliacao-modelagem-taxonomia.md)
- [Fala guiada para reunião](fala-guiada-reuniao-taxonomia.md)
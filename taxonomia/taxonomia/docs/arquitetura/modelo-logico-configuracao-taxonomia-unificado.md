# Modelo lógico unificado - Taxonomia

## Objetivo

Descrever o modelo lógico unificado do Taxonomia, cobrindo tanto o domínio de configuração da taxonomia quanto o domínio operacional do documento, sem separar a solução em modelos independentes.

## Escopo deste modelo

Este modelo representa a solução como um único conjunto coerente de entidades. Dentro dele, há dois recortes funcionais:

- configuração da taxonomia
- operação documental e integração com o repositório

O objetivo é manter um único modelo corporativo, evitando fragmentação documental e divergência de desenho.

## Princípios adotados

- `classificacao` é a entidade central do domínio
- a árvore de taxonomia é modelada por auto-relacionamento pai/filho
- a configuração é versionada e pode existir em rascunho ou publicada
- metadados e associações são configuráveis por classificação
- o documento operacional referencia a taxonomia configurada
- auditoria e histórico existem por contexto, mas dentro do mesmo modelo lógico

## Diagrama 1 - Modelo conceitual unificado

Descrição do objetivo do diagrama: mostrar a visão de negócio das entidades e relacionamentos principais do Taxonomia, sem detalhamento físico de implementação.

```mermaid
erDiagram
    PERFIL_CONFIGURACAO ||--o{ CLASSIFICACAO : aplica
    CATEGORIA_CLASSIFICACAO ||--o{ CLASSIFICACAO : agrupa
    CLASSIFICACAO ||--o{ CLASSIFICACAO : pai_filho
    CLASSIFICACAO ||--o{ CLASSIFICACAO_VERSAO : versiona
    CLASSIFICACAO_VERSAO ||--o{ CLASSIFICACAO_METADADO : configura
    METADADO ||--o{ CLASSIFICACAO_METADADO : participa
    CLASSIFICACAO_VERSAO ||--o{ CLASSIFICACAO_PRODUTO : associa
    PRODUTO ||--o{ CLASSIFICACAO_PRODUTO : participa
    CLASSIFICACAO_VERSAO ||--o{ CLASSIFICACAO_PROCESSO : associa
    PROCESSO ||--o{ CLASSIFICACAO_PROCESSO : participa
    CLASSIFICACAO_VERSAO ||--o{ CLASSIFICACAO_JORNADA : associa
    JORNADA ||--o{ CLASSIFICACAO_JORNADA : participa
    CLASSIFICACAO_VERSAO ||--o{ CLASSIFICACAO_CANAL_NEGOCIO : associa
    CANAL_NEGOCIO ||--o{ CLASSIFICACAO_CANAL_NEGOCIO : participa
    CLASSIFICACAO_VERSAO ||--o{ CLASSIFICACAO_API : associa
    API_EXPOSTA ||--o{ CLASSIFICACAO_API : participa
    CLASSIFICACAO_VERSAO ||--o{ CLASSIFICACAO_HISTORICO : historico
    CLASSIFICACAO_VERSAO ||--o{ CLASSIFICACAO_AUDITORIA : auditoria
    CLASSIFICACAO_VERSAO ||--o{ DOCUMENTO : referencia_regras
    STATUS_DOCUMENTO ||--o{ DOCUMENTO : estado_atual
    ORIGEM_DOCUMENTO ||--o{ DOCUMENTO : origem
    CANAL_ENTRADA ||--o{ DOCUMENTO : canal_entrada
    CLIENTE ||--o{ DOCUMENTO : titular
    DOCUMENTO ||--o{ DOCUMENTO_STATUS_HIST : historico
    DOCUMENTO ||--o{ DOCUMENTO_AUDITORIA : auditoria
    DOCUMENTO ||--o{ ASSINATURA_DOCUMENTO : evidencia_assinatura
    REPOSITORIO_DOCUMENTAL ||--o{ DOCUMENTO_ARMAZENAMENTO : repositorio
    DOCUMENTO ||--o{ DOCUMENTO_ARMAZENAMENTO : armazenamento

    PERFIL_CONFIGURACAO {
      int perfil_configuracao_id PK
      string nome
      bool ativo
    }
    CATEGORIA_CLASSIFICACAO {
      int categoria_classificacao_id PK
      string nome
      bool ativo
    }
    CLASSIFICACAO {
      int classificacao_id PK
      string nome
      int codigo_icor
      int classificacao_pai_id FK
      int categoria_classificacao_id FK
      int perfil_configuracao_id FK
      int ordem_exibicao
      string status_configuracao
      string observacoes
      bool ativo
    }
    CLASSIFICACAO_VERSAO {
      int classificacao_versao_id PK
      int classificacao_id FK
      int numero_versao
      string status_versao
      bool versao_publicada
      datetime publicada_em
      string publicado_por
    }
    METADADO {
      int metadado_id PK
      string nome
      string tipo_dado
      bool ativo
    }
    CLASSIFICACAO_METADADO {
      int classificacao_metadado_id PK
      int classificacao_versao_id FK
      int metadado_id FK
      bool obrigatorio
      bool exibivel
      int ordem_exibicao
    }
    PRODUTO {
      int produto_id PK
      string nome
      bool ativo
    }
    PROCESSO {
      int processo_id PK
      string codigo
      string nome
      bool ativo
    }
    JORNADA {
      int jornada_id PK
      string nome
      bool ativo
    }
    CANAL_NEGOCIO {
      int canal_negocio_id PK
      string nome
      bool ativo
    }
    API_EXPOSTA {
      int api_id PK
      string nome
      string versao
      bool ativo
    }
    CLASSIFICACAO_PRODUTO {
      int classificacao_produto_id PK
      int classificacao_versao_id FK
      int produto_id FK
    }
    CLASSIFICACAO_PROCESSO {
      int classificacao_processo_id PK
      int classificacao_versao_id FK
      int processo_id FK
    }
    CLASSIFICACAO_JORNADA {
      int classificacao_jornada_id PK
      int classificacao_versao_id FK
      int jornada_id FK
    }
    CLASSIFICACAO_CANAL_NEGOCIO {
      int classificacao_canal_id PK
      int classificacao_versao_id FK
      int canal_negocio_id FK
    }
    CLASSIFICACAO_API {
      int classificacao_api_id PK
      int classificacao_versao_id FK
      int api_id FK
    }
    CLASSIFICACAO_HISTORICO {
      bigint historico_id PK
      int classificacao_versao_id FK
      string evento
      datetime data_evento
      string usuario_evento
    }
    CLASSIFICACAO_AUDITORIA {
      bigint auditoria_id PK
      int classificacao_versao_id FK
      string acao
      datetime data_evento
      string usuario_evento
      string payload_diferencas
    }
    CLIENTE {
      string cliente_id PK
      string tipo_pessoa
    }
    STATUS_DOCUMENTO {
      int status_codigo PK
      string nome
      string tipo_certificacao
      bool ativo
    }
    ORIGEM_DOCUMENTO {
      int origem_id PK
      string nome
      bool ativo
    }
    CANAL_ENTRADA {
      int canal_id PK
      string nome
      bool ativo
    }
    DOCUMENTO {
      string documento_id PK
      string titulo
      int classificacao_versao_id FK
      string cliente_id FK
      int status_codigo FK
      int origem_id FK
      int canal_id FK
      string agencia
      string conta
      datetime data_criacao
      string usuario_criacao
      bool digitizado
      string hash_documento
    }
    DOCUMENTO_STATUS_HIST {
      bigint hist_id PK
      string documento_id FK
      int status_codigo FK
      datetime data_evento
      string usuario_evento
      string observacao
    }
    DOCUMENTO_AUDITORIA {
      bigint audit_id PK
      string documento_id FK
      string acao
      datetime data_evento
      string usuario_evento
      string payload_diferencas
    }
    ASSINATURA_DOCUMENTO {
      bigint assinatura_id PK
      string documento_id FK
      string sistema_assinador
      string provedor_assinatura
      string formato_assinatura
      string protocolo_assinatura
      string hash_assinado
      datetime data_assinatura
      string status_validacao
    }
    REPOSITORIO_DOCUMENTAL {
      int repositorio_id PK
      string nome
      string tipo_repositorio
      bool ativo
    }
    DOCUMENTO_ARMAZENAMENTO {
      bigint documento_armazenamento_id PK
      string documento_id FK
      int repositorio_id FK
      string identificador_externo
      string caminho_objeto
      string formato_conteudo
      string hash_conteudo
      bool origem_legado
      string status_sincronizacao
      datetime atualizado_em
    }
```

## Diagrama 2 - Modelo lógico unificado

Descrição do objetivo do diagrama: detalhar a estrutura lógica em nível de banco, com entidades técnicas, chaves e relacionamentos para orientar DDL e implementação.

```mermaid
erDiagram
    tax_perfil_configuracao ||--o{ tax_classificacao : perfil_configuracao_id
    tax_categoria_classificacao ||--o{ tax_classificacao : categoria_classificacao_id
    tax_classificacao ||--o{ tax_classificacao : classificacao_pai_id
    tax_classificacao ||--o{ tax_classificacao_versao : classificacao_id
    tax_classificacao_versao ||--o{ tax_classificacao_metadado : classificacao_versao_id
    tax_metadado ||--o{ tax_classificacao_metadado : metadado_id
    tax_classificacao_versao ||--o{ tax_classificacao_produto : classificacao_versao_id
    tax_produto ||--o{ tax_classificacao_produto : produto_id
    tax_classificacao_versao ||--o{ tax_classificacao_processo : classificacao_versao_id
    tax_processo ||--o{ tax_classificacao_processo : processo_id
    tax_classificacao_versao ||--o{ tax_classificacao_jornada : classificacao_versao_id
    tax_jornada ||--o{ tax_classificacao_jornada : jornada_id
    tax_classificacao_versao ||--o{ tax_classificacao_canal_negocio : classificacao_versao_id
    tax_canal_negocio ||--o{ tax_classificacao_canal_negocio : canal_negocio_id
    tax_classificacao_versao ||--o{ tax_classificacao_api : classificacao_versao_id
    tax_api_exposta ||--o{ tax_classificacao_api : api_id
    tax_classificacao_versao ||--o{ tax_classificacao_historico : classificacao_versao_id
    tax_classificacao_versao ||--o{ tax_classificacao_auditoria : classificacao_versao_id
    tax_classificacao_versao ||--o{ tax_documento : classificacao_versao_id
    tax_cliente ||--o{ tax_documento : cliente_id
    tax_status_documento ||--o{ tax_documento : status_codigo
    tax_origem_documento ||--o{ tax_documento : origem_id
    tax_canal_entrada ||--o{ tax_documento : canal_id
    tax_documento ||--o{ tax_documento_status_hist : documento_id
    tax_documento ||--o{ tax_documento_auditoria : documento_id
    tax_documento ||--o{ tax_assinatura_documento : documento_id
    tax_repositorio_documental ||--o{ tax_documento_armazenamento : repositorio_id
    tax_documento ||--o{ tax_documento_armazenamento : documento_id

    tax_perfil_configuracao {
      int perfil_configuracao_id PK
      varchar nome UK
      varchar descricao
      boolean ativo
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_categoria_classificacao {
      int categoria_classificacao_id PK
      varchar nome UK
      varchar descricao
      boolean ativo
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_classificacao {
      int classificacao_id PK
      varchar nome
      int codigo_icor UK
      int classificacao_pai_id FK
      int categoria_classificacao_id FK
      int perfil_configuracao_id FK
      int ordem_exibicao
      varchar status_configuracao
      varchar observacoes
      boolean ativo
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_classificacao_versao {
      int classificacao_versao_id PK
      int classificacao_id FK
      int numero_versao
      varchar status_versao
      boolean versao_publicada
      timestamp publicada_em
      varchar publicado_por
      varchar ultima_justificativa
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_metadado {
      int metadado_id PK
      varchar nome UK
      varchar codigo UK
      varchar tipo_dado
      boolean obrigatoriedade_padrao
      boolean ativo
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_classificacao_metadado {
      int classificacao_metadado_id PK
      int classificacao_versao_id FK
      int metadado_id FK
      boolean obrigatorio
      boolean exibivel
      boolean pesquisavel
      int ordem_exibicao
      varchar regra_validacao
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_jornada {
      int jornada_id PK
      varchar nome UK
      varchar descricao
      boolean ativo
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_canal_negocio {
      int canal_negocio_id PK
      varchar nome UK
      varchar descricao
      boolean ativo
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_api_exposta {
      int api_id PK
      varchar nome
      varchar versao
      varchar rota_base
      boolean ativo
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_classificacao_produto {
      int classificacao_produto_id PK
      int classificacao_versao_id FK
      int produto_id FK
      timestamp criado_em
    }

    tax_classificacao_processo {
      int classificacao_processo_id PK
      int classificacao_versao_id FK
      int processo_id FK
      timestamp criado_em
    }

    tax_classificacao_jornada {
      int classificacao_jornada_id PK
      int classificacao_versao_id FK
      int jornada_id FK
      timestamp criado_em
    }

    tax_classificacao_canal_negocio {
      int classificacao_canal_id PK
      int classificacao_versao_id FK
      int canal_negocio_id FK
      timestamp criado_em
    }

    tax_classificacao_api {
      int classificacao_api_id PK
      int classificacao_versao_id FK
      int api_id FK
      timestamp criado_em
    }

    tax_classificacao_historico {
      bigint historico_id PK
      int classificacao_versao_id FK
      varchar evento
      timestamp data_evento
      varchar usuario_evento
      varchar observacao
    }

    tax_classificacao_auditoria {
      bigint auditoria_id PK
      int classificacao_versao_id FK
      varchar acao
      timestamp data_evento
      varchar usuario_evento
      text payload_diferencas
    }

    tax_cliente {
      varchar cliente_id PK
      varchar tipo_pessoa
      timestamp criado_em
    }

    tax_status_documento {
      int status_codigo PK
      varchar nome
      varchar tipo_certificacao
      boolean ativo
    }

    tax_origem_documento {
      int origem_id PK
      varchar nome
      boolean ativo
    }

    tax_canal_entrada {
      int canal_id PK
      varchar nome
      boolean ativo
    }

    tax_documento {
      varchar documento_id PK
      varchar titulo_documento
      int classificacao_versao_id FK
      varchar cliente_id FK
      int status_codigo FK
      int origem_id FK
      int canal_id FK
      varchar agencia
      varchar conta
      timestamp data_criacao
      varchar usuario_criacao
      boolean digitizado
      varchar hash_documento
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_documento_status_hist {
      bigint hist_id PK
      varchar documento_id FK
      int status_codigo FK
      timestamp data_evento
      varchar usuario_evento
      varchar observacao
    }

    tax_documento_auditoria {
      bigint audit_id PK
      varchar documento_id FK
      varchar acao
      timestamp data_evento
      varchar usuario_evento
      text payload_diferencas
    }

    tax_assinatura_documento {
      bigint assinatura_id PK
      varchar documento_id FK
      varchar sistema_assinador
      varchar provedor_assinatura
      varchar tipo_assinatura
      varchar formato_assinatura
      varchar protocolo_assinatura
      varchar hash_assinado
      timestamp data_assinatura
      varchar fonte_carimbo_tempo
      varchar status_validacao
      timestamp criado_em
    }

    tax_repositorio_documental {
      int repositorio_id PK
      varchar nome UK
      varchar tipo_repositorio
      boolean ativo
      timestamp criado_em
      timestamp atualizado_em
    }

    tax_documento_armazenamento {
      bigint documento_armazenamento_id PK
      varchar documento_id FK
      int repositorio_id FK
      varchar identificador_externo
      varchar caminho_objeto
      varchar formato_conteudo
      varchar hash_conteudo
      boolean origem_legado
      varchar status_sincronizacao
      timestamp criado_em
      timestamp atualizado_em
    }
```

## Leitura do modelo

### Núcleo de configuração

- `tax_classificacao` representa o item navegável da árvore
- `tax_classificacao_versao` separa identidade da classificação do seu conteúdo versionado
- `tax_categoria_classificacao` mantém os grandes grupos do domínio

### Configuração por versão

- metadados, associações e publicação vivem no nível da versão
- isso permite manter rascunho e versão publicada sem sobrescrever histórico

### Associações

- Produto, Processo, Jornada, Canal e API são N:N com a classificação versionada
- esse desenho suporta os contadores e painéis mostrados na UI

### Governança

- `tax_classificacao_historico` registra eventos funcionais
- `tax_classificacao_auditoria` registra trilha técnica/detalhada

### Operação documental

- `tax_documento` passa a referenciar `tax_classificacao_versao`, e não apenas produto/processo/ICOR de forma dispersa
- isso cria rastreabilidade direta entre documento operacional e configuração válida da taxonomia
- status, origem, canal de entrada e cliente permanecem no mesmo modelo, mas como recorte operacional
- assinatura digital é realizada por aplicação externa, com armazenamento de evidências em `tax_assinatura_documento`
- vínculo de armazenamento legado/moderno é controlado por `tax_documento_armazenamento` e `tax_repositorio_documental`

## Regras sugeridas para a próxima DDL

1. `tax_classificacao.codigo_icor` deve ser único no nível da classificação ou da versão, conforme definição final de negócio.
2. Só uma versão publicada por classificação deve poder ficar ativa ao mesmo tempo.
3. Associações novas devem considerar apenas entidades ativas.
4. Exclusão física deve ser bloqueada para classificações já vinculadas ou publicadas.
5. A ordenação da árvore deve usar `ordem_exibicao` mais critério secundário por nome.
6. `tax_documento.classificacao_versao_id` deve apontar para a versão publicada vigente no momento da captura ou classificação.
7. Evidências de assinatura digital devem registrar o sistema assinador responsável (ASDI), o provedor integrado (DocuSign) e a origem do carimbo temporal (relógio atômico do Observatório Nacional).
8. Conteúdo em base64 deve ser tratado como trânsito de integração; armazenamento persistente deve ser referência para repositório documental.

## Pontos ainda em aberto

- `codigo_icor` pertence à classificação base ou à versão da classificação
- jornadas e APIs são catálogos internos ou integrações externas sincronizadas
- status de configuração final da UI (`rascunho`, `validado`, `publicado`, `inativo`) e suas transições
- necessidade de N:N entre processo e tipo/classificação no nível da versão
- política de retenção da evidência de assinatura (payload completo x metadados mínimos)
- estratégia de reconciliação entre armazenamento legado (FileNet) e moderno (Blob) durante transição

## Conclusão arquitetural

A solução deve manter um único modelo lógico do Taxonomia, com dois recortes internos no mesmo desenho:

- recorte de configuração e governança da taxonomia
- recorte operacional de documento e integração ECM

Essa abordagem reduz ambiguidade de fronteira e facilita rastreabilidade ponta a ponta entre parametrização e uso efetivo.

## Referências

- [Avaliação da modelagem de dados frente às fontes de verdade](avaliacao-modelagem-taxonomia.md)
- [Diagramas para criação do banco - Taxonomia](diagramas-banco-taxonomia.md)
- [Jira - épico e histórias](../produto/jira-epico-historias-taxonomia.md)
- [Versão executiva do modelo lógico](modelo-logico-taxonomia-executivo.md)
- [Correlação GCC x Taxonomia - modernização](correlacao-gcc-taxonomia-modernizacao.md)
# Diagramas para criação do banco - Taxonomia

## Objetivo

Consolidar os diagramas mínimos para apoiar modelagem e implementação do banco de dados do Taxonomia, tomando como base a fonte da verdade funcional do projeto.

## Premissas de modelagem

- classificação documental em três categorias: Pessoal, Negócio e Organização
- regras de classificação orientadas por metadados (produto, processo, tipo documental e contexto de cliente)
- governança com histórico/auditoria e controle de status documental
- nomenclatura técnica em snake_case para facilitar implementação e consulta

## Diagrama 1 - Modelo conceitual 
Representação abstrata dos dados, que busca detalhar as necessidades do usuário e as regras de negócio, independente de qualquer tecnologia ou sistema de gerenciamento de banco de dados. O Modelo conceitual representa graficamente "objetos", suas "propriedades" e "ações", por meio de entidades, atributos e relacionamentos, respectivamente.

Descrição do relacionamento entre as entidades:

O **Produto** pode possuir um ou mais **Processos**. Cada **Processo** representa uma etapa ou fluxo de negócio relacionado ao Produto e pode estar associado a um ou mais **Tipos de Documento**. O **Tipo de Documento** define a natureza documental esperada para aquele processo e é utilizado para classificar um ou mais **Documentos**. Cada **Documento** pertence a um tipo documental e mantém os metadados necessários para sua identificação, classificação, status, origem e rastreabilidade.

```mermaid
erDiagram
    CATEGORIA ||--o{ TIPO_DOCUMENTO : contem
    PRODUTO ||--o{ PROCESSO : possui
    PROCESSO ||--o{ TIPO_DOCUMENTO : permite
    TIPO_DOCUMENTO ||--o{ DOCUMENTO : classifica
    CLIENTE ||--o{ DOCUMENTO : referencia
    STATUS_DOCUMENTO ||--o{ DOCUMENTO : estado_atual
    ORIGEM_DOCUMENTO ||--o{ DOCUMENTO : origem
    CANAL_ENTRADA ||--o{ DOCUMENTO : canal
    DOCUMENTO ||--o{ DOCUMENTO_STATUS_HIST : historico
    DOCUMENTO ||--o{ DOCUMENTO_AUDITORIA : auditoria

    CATEGORIA {
      int categoria_id PK
      string nome
      string descricao
      bool ativo
    }
    TIPO_DOCUMENTO {
      int tipo_documento_id PK
      int icor_codigo UK
      string nome
      int categoria_id FK
      bool ativo
    }
    PRODUTO {
      int produto_id PK
      string nome
      bool ativo
    }
    PROCESSO {
      int processo_id PK
      string nome
      int produto_id FK
      bool ativo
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
      int produto_id FK
      int processo_id FK
      int tipo_documento_id FK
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
```

## Diagrama 2 - Modelo lógico operacional alinhado ao modelo unificado
Representação mais detalhada do modelo conceitual, que busca descrever como os dados serão armazenados no banco de dados. O Modelo lógico identifica as entidades, os atributos, as chaves primárias e estrangeiras, e os relacionamentos entre as entidades.

Este diagrama deve ser interpretado em conjunto com o [Modelo lógico de configuração do Taxonomia - unificado](modelo-logico-configuracao-taxonomia-unificado.md). O recorte abaixo apresenta as entidades operacionais do documento já alinhadas à versão de classificação, às evidências de assinatura e ao armazenamento documental.

Todas as entidades deste recorte estão conectadas direta ou indiretamente a `tax_documento`: a classificação define a versão da regra aplicada; cliente, status, origem e canal qualificam o documento; histórico, auditoria e assinatura registram seus eventos; e armazenamento relaciona o documento ao repositório legado ou moderno.

```mermaid
erDiagram
    tax_classificacao ||--o{ tax_classificacao_versao : classificacao_id
    tax_classificacao_versao ||--o{ tax_documento : classificacao_versao_id
    tax_cliente ||--o{ tax_documento : cliente_id
    tax_status_documento ||--o{ tax_documento : status_codigo
    tax_origem_documento ||--o{ tax_documento : origem_id
    tax_canal_entrada ||--o{ tax_documento : canal_id
    tax_documento ||--o{ tax_documento_status_hist : documento_id
    tax_status_documento ||--o{ tax_documento_status_hist : status_codigo
    tax_documento ||--o{ tax_documento_auditoria : documento_id
    tax_documento ||--o{ tax_assinatura_documento : documento_id
    tax_repositorio_documental ||--o{ tax_documento_armazenamento : repositorio_id
    tax_documento ||--o{ tax_documento_armazenamento : documento_id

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

    tax_classificacao_versao {
      int classificacao_versao_id PK
      int classificacao_id FK
      int numero_versao
      varchar status_versao
      boolean versao_publicada
      timestamp publicada_em
      varchar publicado_por
    }

    tax_classificacao {
      int classificacao_id PK
      varchar nome
      int codigo_icor UK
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

## Diagrama 3 - Máquina de estados documental

Objetivo: apresentar os estados possíveis do documento e as transições permitidas ao longo do ciclo de vida operacional.

```mermaid
stateDiagram-v2
    [*] --> S0
    S0: 0 - Ativo (nao certificado)
    S1: 1 - Rejeitado
    S2: 2 - Analise anti-fraude
    S3: 3 - Inibido (nao certificado)
    S8: 8 - Excluido (nao certificado)
    S9: 9 - Em analise
    S10: 10 - Ativo (certificado)
    S11: 11 - Rejeitado (certificado)
    S12: 12 - Analise anti-fraude (certificado)
    S13: 13 - Inibido (certificado)
    S18: 18 - Excluido (certificado)
    S19: 19 - Inativo
    S20: 20 - Vencido

    S0 --> S1
    S0 --> S2
    S0 --> S3
    S0 --> S8
    S0 --> S9
    S9 --> S10
    S9 --> S11
    S9 --> S12
    S10 --> S13
    S10 --> S18
    S10 --> S19
    S10 --> S20
    S11 --> S19
    S12 --> S19
    S13 --> S19
    S18 --> S19
    S19 --> S10
```

## Tabelas mínimas para primeira sprint de banco

- `tax_categoria_classificacao`
- `tax_classificacao`
- `tax_classificacao_versao`
- `tax_metadado`
- `tax_classificacao_metadado`
- `tax_status_documento`
- `tax_documento`
- `tax_documento_status_hist`
- `tax_documento_auditoria`
- `tax_assinatura_documento`
- `tax_repositorio_documental`
- `tax_documento_armazenamento`

## Pontos para validação com negócio e arquitetura

- obrigatoriedade de `cliente_id`, `agencia` e `conta` por escopo de classificação
- cardinalidade das associações entre classificação, produto, processo, jornada, canal e API
- domínio fechado dos códigos de status e transições permitidas
- estratégia de versionamento da classificação e impacto histórico
- mapeamento oficial de `origem_documento` e `canal_entrada`

## Referências

- [Fonte da verdade - Taxonomia](../produto/fonte-da-verdade-taxonomia.md)
- [ADR-0004 - Governança de dados, auditoria e versionamento](../adr/adr-0004-governanca-dados-taxonomia.md)

## Artefato derivado

- [DDL inicial do Taxonomia (PostgreSQL)](ddl-inicial-taxonomia.sql)
- [Massa de dados mínima para homologação](dados-homologacao-taxonomia.sql)

## Avaliação complementar

- [Avaliação da modelagem de dados frente às fontes de verdade](avaliacao-modelagem-taxonomia.md)
- [Correlação GCC x Taxonomia - modernização](correlacao-gcc-taxonomia-modernizacao.md)

## Modelo lógico consolidado

- [Modelo lógico unificado do Taxonomia](modelo-logico-configuracao-taxonomia-unificado.md)
- [Modelo lógico unificado - versão executiva](modelo-logico-taxonomia-executivo.md)
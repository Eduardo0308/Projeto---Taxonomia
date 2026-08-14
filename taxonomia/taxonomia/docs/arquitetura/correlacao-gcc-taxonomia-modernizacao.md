# Correlação GCC x Taxonomia - Modernização FileNet

## Objetivo

Consolidar a correlação entre as decisões da modernização do GCC e a modelagem de dados do Taxonomia, para garantir aderência arquitetural e evitar lacunas de contexto.

## Contexto correlacionado

Informações validadas no workspace:

- O legado atual utiliza FileNet com armazenamento documental e metadados associados a DB2 interno da ferramenta.
- A modernização GCC substitui gradualmente o lock-in do FileNet por arquitetura cloud native.
- O alvo GCC adota separação entre metadados e arquivo:
  - metadados em MongoDB
  - arquivos em Azure Blob Storage
- A assinatura digital é parte crítica do fluxo documental e ocorre por integração, com aplicação dedicada de assinatura.
- O sistema assinador do banco é o ASDI.
- No contexto de modernização GCC, o ASDI integra com serviço externo DocuSign e utiliza carimbo de tempo do relógio atômico do Observatório Nacional.

## Evidências na documentação GCC

- [Gestão de Conteúdo - Tech Modernization](../../GCC/docs/arquitetura/Gestao-de-Conteudo-Tech-Modernization.md): substituição gradual do legado, convivência com FileNet e separação metadados/arquivos.
- [ADR-0003 MongoDB metadados](../../GCC/docs/adr/adr-0003-banco-dados-MongoDB-persistencia-metadados.md): metadados semiestruturados, evolução de esquema e consultas dinâmicas.
- [ADR-0004 Azure Blob](../../GCC/docs/adr/adr-0004-azure-blob-storage-persistencia-arquivos.md): persistência de binários em object storage com acesso controlado.
- [ADR-0011 Idempotência](../../GCC/docs/adr/adr-0011-idempotencia-operacoes-escrita.md): deduplicação e consistência em convivência moderno x legado.
- [ASDI extraído](../../GCC/docs/arquitetura/_extracted/ASDI_.md): API de integração para envio ao repositório central e retorno do processo de assinatura.

## Implicações para o Taxonomia

### 1. Mesmo princípio anti lock-in

Taxonomia deve seguir a mesma direção da modernização GCC:

- evitar dependência estrutural de FileNet/DB2 como núcleo da solução
- manter abstração de repositório para convivência e transição
- permitir rastreabilidade de origem do documento (legado ou moderno)

### 2. Separação metadado x conteúdo

No desenho de dados, metadados e vínculo documental devem ser separados do conteúdo binário:

- metadados e classificação: domínio de configuração/operação do Taxonomia
- conteúdo binário: repositório documental corporativo (Blob/legado), acessado por integração

### 3. Assinatura digital externa obrigatória

Taxonomia não assina documentos. Taxonomia referencia evidências de assinatura:

- sistema assinador
- sistema assinador (ASDI)
- provedor integrado de assinatura (DocuSign)
- fonte de carimbo temporal (relógio atômico do Observatório Nacional)
- protocolo transacional
- hash e status de validação
- data/hora da assinatura

### 4. Idempotência e reconciliação

Operações de escrita que atualizam metadados, status e vínculo documental devem herdar estratégia de idempotência da modernização GCC, principalmente em cenários de retry/reprocessamento.

## Regras de alinhamento recomendadas

1. Persistir no Taxonomia apenas referência do conteúdo (id externo, caminho lógico, hash), não o payload base64 como armazenamento definitivo.
2. Registrar repositório de origem e repositório alvo para suportar transição FileNet -> plataforma modernizada.
3. Exigir correlação técnica (`correlation_id`/`idempotency_key`) em operações de integração documental críticas.
4. Manter trilha de auditoria para mudança de classificação, status documental e confirmação de assinatura.
5. Tratar indisponibilidade de assinatura externa como evento de integração, com política de reprocessamento.

## Impacto direto no modelo lógico unificado

O modelo deve contemplar explicitamente:

- entidade de evidência de assinatura (`tax_assinatura_documento`)
- entidade de vínculo de armazenamento/repositório (`tax_documento_armazenamento`)
- catálogo de repositórios (`tax_repositorio_documental`)

Com isso, Taxonomia mantém consistência com a estratégia do GCC e reduz risco de lock-in técnico na evolução da plataforma.

## Referências

- [Modelo lógico unificado - Taxonomia](modelo-logico-configuracao-taxonomia-unificado.md)
- [Fonte da verdade - Taxonomia](../produto/fonte-da-verdade-taxonomia.md)
- [Resumo executivo - Taxonomia](../produto/resumo-executivo-taxonomia.md)
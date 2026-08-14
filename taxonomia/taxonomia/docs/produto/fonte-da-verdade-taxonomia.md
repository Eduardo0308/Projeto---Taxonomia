# Fonte da verdade - Taxonomia

## Referência canônica

Este documento resume os pontos principais do artefato oficial abaixo, que deve prevalecer em caso de divergência:

- [Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc](Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc) - Confluence (https://confluence.bradesco.com.br:8443/pages/viewpage.action?pageId=3308065627)

## Escopos de classificação

- Documentos Pessoais
- Documentos de Negócio
- Documentos da Organização

## Diretriz de classificação

A classificação deve considerar contexto e metadados disponíveis para cada documento, com refinamento contínuo baseado no resultado operacional.

Sinais principais observados no documento de referência:

- vínculo de cliente (id_cliente)
- produto (ID_Produto)
- processo (Código_Processo)
- tipo do documento (ICOR/Código_Documento e tipo_documento)
- informações complementares como conta e agência

Fluxo de decisão consolidado no documento oficial:

1. Verificar presença e validade de `id_cliente`.
2. Com `id_cliente` presente, diferenciar escopo Pessoal e Negócio pelo contexto de tipo documental, produto e processo.
3. Com `id_cliente` ausente/não aplicável, classificar como Organização quando o contexto for interno/corporativo.

Evidência adicional de protótipo (`Imagens/Taxonomia.png`):

- Produto, Processo e ICOR aparecem como pilares da classificação operacional.
- `ID_CLIENTE` é tratado na aba de metadados como metadado obrigatório.
- O ciclo de configuração expõe etapas de `Dados Gerais`, `Metadados`, `Associações`, `Histórico`, `Auditoria` e `Integrações`.

## Metadados centrais

O documento de referência apresenta tabela de metadados para armazenamento no repositório corporativo, incluindo campos de identificação, origem, canal, status e rastreabilidade.

Campos centrais citados:

- ID_Produto
- Código_Processo
- Código_Documento (ICOR)
- ID_Cliente
- Data_Criação
- Usuário_de_Criação
- Código_Status_Documento
- Canal
- ID_Documento
- Titulo_Documento

Também é indicada uma tabela de classificação para auditoria do resultado, com vínculo entre `id_documento` e `categoria_documento`.

No documento exportado do Confluence (tabela de metadados de exemplo), o campo `Tipo_assinatura` está descrito com os valores `GACD,DOCSIGN`.

## Assinatura digital externa (contexto obrigatório)

A assinatura digital do documento não é realizada pelo Taxonomia.

No fluxo corporativo, a assinatura é realizada pelo sistema ASDI (externo ao Taxonomia).

No contexto de modernização do GCC, o ASDI integra com o serviço DocuSign e utiliza carimbo de tempo fornecido pelo relógio atômico do Observatório Nacional.

Implicações para o Taxonomia:

- armazenar vínculo do documento com a evidência de assinatura recebida
- preservar rastreabilidade de protocolo/transação de assinatura
- manter metadados técnicos para validação posterior (formato, hash, data/hora e status)
- tratar indisponibilidade do serviço externo como evento de integração, e não como regra interna de classificação

## Ciclo de status

O documento de referência explicita códigos de status para o ciclo de vida documental, com valores como:

- 0, 1, 2, 3, 8, 9
- 10, 11, 12, 13, 18
- 19, 20

Esses códigos devem ser tratados como referência para regras de negócio, auditoria e governança operacional.

## Padronização da taxonomia

Diretrizes explicitadas no documento de referência:

- categorias com nomenclatura padronizada e consistente
- tipos documentais com convenção de escrita uniforme
- evitar siglas, exceto abreviações amplamente consagradas (por exemplo, CPF/CNPJ/RG/CNH)

## Regras de manutenção

- categorias são tratadas como estrutura estável e não devem ser alteradas com frequência
- evolução ocorre principalmente no nível de tipos documentais (criação, ajuste e substituição)
- manutenção deve ser contínua, acompanhando mudanças legais, operacionais e de negócio

## Observação de uso

Este resumo não substitui a referência oficial. Ele existe para facilitar navegação no repositório e alinhamento das ADRs e documentos de produto.
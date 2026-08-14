# Avaliação da modelagem de dados - Taxonomia

## Objetivo

Avaliar a modelagem de dados atual à luz das fontes de verdade funcionais do projeto, para reduzir o risco de deixar de considerar elementos relevantes da solução.

## Fontes de verdade consideradas

- [Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc](../produto/Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc)
- [Jira - épico e histórias](../produto/jira-epico-historias-taxonomia.md)
- [De-para de histórias para planning](../produto/de-para-historias-taxonomia-planning.md)
- imagens da tela principal e da jornada de criação/manutenção em [Imagens](../produto/Imagens)

## Conclusão principal

A modelagem atual registrada em [diagramas-banco-taxonomia.md](diagramas-banco-taxonomia.md) deve ser lida em dois eixos complementares de avaliação:

- eixo operacional: a estrutura atende bem o cenário de repositório documental, com controle de metadados, status e trilha operacional do documento
- eixo de governança: a estrutura ainda requer evolução para cobrir integralmente o cadastro governado de classificações taxonômicas observado nas histórias do Jira e nas telas

Assim, a conclusão não é de substituição entre modelos, e sim de completude: o componente operacional já está bem representado, enquanto o componente de governança taxonômica precisa ser explicitado e consolidado no mesmo modelo lógico unificado.

## Evidências encontradas

### 1. As histórias do Jira estão centradas em entidades de configuração

As histórias TAX-04, TAX-05 e TAX-06 tratam explicitamente de CRUD de Produto, Processo e ICOR. 
As histórias TAX-07 a TAX-10 tratam de consulta/manutenção dessas entidades em tela, com filtros, paginação, ordenação, ativação/inativação e bloqueio de exclusão física quando houver vínculo.

Impacto na modelagem:

- o banco precisa modelar entidades mestres de parametrização, não apenas documentos ingestados
- as regras de relacionamento entre Produto, Processo e ICOR precisam ser persistidas explicitamente
- o conceito de “somente ativos para novas associações” precisa aparecer no desenho lógico

### 2. A tela principal mostra uma entidade central chamada Classificação

Os prints da jornada de criação mostram campos como:

- Nome da Classificação
- Código ICOR
- Descrição
- Categoria Pai
- Status
- Ordem de Exibição
- Observações

Impacto na modelagem:

- falta uma entidade central de classificação taxonômica
- falta hierarquia pai/filho na estrutura da árvore
- falta coluna de ordenação de exibição
- falta campo de observações e controle explícito de status na entidade de classificação

### 3. A UI mostra ciclo de configuração por etapas

As etapas exibidas nas telas são:

- Dados Gerais
- Metadados
- Associações
- Histórico
- Auditoria
- Integrações

Na visão detalhada da classificação também aparecem abas de:

- Histórico
- Auditoria
- Integrações

Impacto na modelagem:

- o modelo precisa armazenar configuração de metadados por classificação
- o modelo precisa armazenar associações com Produto, Processo, Jornadas, Canais e Integrações (incluindo APIs?)
- o modelo precisa armazenar histórico de versão/publicação da classificação
- o modelo precisa armazenar trilha de auditoria da configuração, separada da auditoria do documento operacional

### 4. Nova evidência do protótipo `Taxonomia.png`

O print da tela reforça sinais importantes de modelagem:

- existe governança explícita por versão (exemplo visual: versão 4.2 ativa)
- fluxo de ciclo de vida da configuração com ações distintas (`Salvar rascunho`, `Validar configuração`, `Publicar nova versão`)
- `Produto`, `Processo` e `Código do Documento (ICOR)` aparecem como pilares da classificação operacional
- regra explícita de que `ID_CLIENTE` é validado como metadado obrigatório quando aplicável ao escopo; quando `id_cliente` está ausente ou nulo, o enquadramento segue para `escopo_classificacao = 'Organização'`

Impacto na modelagem:

- reforçar campos de estado/etapa de configuração no versionamento
- garantir persistência de regras de obrigatoriedade por metadado na associação classificação-versão x metadado
- manter separação entre cadastro mestre (produto/processo/ICOR) e vínculo configurado por versão

### 5. A UI mostra governança de versão e publicação

Os prints mostram explicitamente:

- versão da classificação
- salvar rascunho
- validar configuração
- publicar nova versão
- última atualização
- autor da última alteração

Impacto na modelagem:

- falta versionamento da classificação
- falta estado de rascunho/publicado
- falta mecanismo para congelar versões já publicadas
- falta histórico de alterações por versão

### 6. A tela mostra resumo de utilização

Na lateral aparecem contadores de:

- Produtos associados
- Processos associados
- Jornadas associadas
- Canais associados

Impacto na modelagem:

- o relacionamento com Produto e Processo não é suficiente
- faltam entidades/associações para Jornada e Canal de negócio
- esses contadores indicam cardinalidades N:N, não apenas vínculos simples na tabela principal

### 7. O documento funcional reforça metadados e regras, mas não substitui o modelo de configuração

O documento canônico detalha metadados de armazenamento como `ID_Produto`, `Código_Processo`, `ID_Cliente`, `Código_Status_Documento`, `Canal` e outros. Isso é fundamental para o contexto documental.

Impacto na modelagem:

- esses metadados continuam válidos para o conteúdo/documento
- porém a taxonomia também precisa de um modelo próprio de configuração para definir quais metadados são permitidos, obrigatórios, exibidos e associados a cada classificação

## Lacunas da modelagem atual

Hoje, o modelo não representa explicitamente os seguintes conceitos centrais da solução:

1. `tax_classificacao`
2. hierarquia de classificação com `classificacao_pai_id`
3. versionamento de classificação
4. estado de publicação (`rascunho`, `publicado`, `inativo`, por exemplo)
5. catálogo de metadados configuráveis
6. associação N:N entre classificação e metadados, com obrigatoriedade e ordem de exibição
7. associação N:N entre classificação e processo
8. associação N:N entre classificação e produto
9. associação N:N entre classificação e jornada
10. associação N:N entre classificação e canal de negócio
11. associação N:N entre classificação e API
12. histórico da configuração da classificação
13. auditoria da configuração da classificação
14. perfil de configuração aplicado à classificação

## Ajuste recomendado de direção

Manter um único modelo lógico com dois recortes internos:

### Recorte 1 - Configuração da taxonomia

Responsável por manter a estrutura e governança das classificações.

Entidades recomendadas:

- `tax_classificacao`
- `tax_classificacao_versao`
- `tax_metadado`
- `tax_classificacao_metadado`
- `tax_classificacao_produto`
- `tax_classificacao_processo`
- `tax_classificacao_jornada`
- `tax_classificacao_canal`
- `tax_classificacao_api`
- `tax_classificacao_auditoria`
- `tax_classificacao_historico`
- `tax_perfil_configuracao`

### Recorte 2 - Documento operacional / repositório

Responsável pelo documento armazenado e seus metadados efetivos no ECM.

Entidades já próximas desse objetivo:

- `tax_documento`
- `tax_documento_status_hist`
- `tax_documento_auditoria`
- `tax_status_documento`
- `tax_origem_documento`
- `tax_cliente`

## Recomendação prática imediata

Antes de aprofundar a DDL física, consolidar um modelo lógico unificado com a entidade de classificação no centro e com vínculo explícito entre a configuração versionada e o documento operacional. Sem isso, há risco de o banco ficar correto para ingestão documental, mas insuficiente para suportar as telas e histórias do Jira. Esta recomendação foi atendida no documento [Modelo lógico de configuração do Taxonomia - unificado](modelo-logico-configuracao-taxonomia-unificado.md).

## Próximo passo sugerido

Evoluir o DDL para refletir esse modelo lógico único, preservando os dois recortes internos no mesmo desenho de solução.
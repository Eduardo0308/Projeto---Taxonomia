# Taxonomia

Repositório da modernização do sistema de Taxonomia de Documentos da PGDC.

O objetivo do projeto é evoluir a gestão de classificações documentais com uma experiência mais clara para o usuário, mantendo governança, rastreabilidade e integração com o ecossistema corporativo.

## Fonte da verdade

O documento oficial de referência funcional do domínio é:

- [Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc](docs/produto/Novo+GCC+-Estratégia+para+nova+classificação+de+Documentos+(Taxonomia).doc)

Todo conteúdo derivado neste repositório deve ser interpretado como apoio e precisa se manter aderente a essa referência.

## O que este repositório concentra

- documentação do produto e do domínio
- decisões arquiteturais registradas em ADRs
- material de apoio para épicos, histórias e fatiamento funcional
- referências visuais dos protótipos de tela

## Visão do sistema

O Taxonomia organiza e administra classificações documentais com foco em três escopos principais: Documento Pessoal, Documento de Negócio e Documento da Organização.

Pelos protótipos atuais, o sistema suporta:

- navegação em árvore de classificações
- criação, edição, duplicação e exclusão controlada de itens
- manutenção de dados gerais, metadados, associações, histórico, auditoria e integrações
- acompanhamento de status, versão e perfil de configuração
- associação de classificações a produtos, processos, jornadas, canais e APIs
- classificação por regras baseadas em metadados (como produto, processo, tipo de documento e contexto de cliente)

## Documentos principais

- [Indice de leitura e apresentacao](docs/indice-apresentacao-taxonomia.md)
- [Página-mãe da documentação](docs/pagina-mae-taxonomia.md)
- [Resumo executivo do sistema](docs/produto/resumo-executivo-taxonomia.md)
- [Síntese da fonte da verdade](docs/produto/fonte-da-verdade-taxonomia.md)
- [Lista de ADRs](docs/adr/README.md)
- [Épico e histórias](docs/produto/jira-epico-historias-taxonomia.md)
- [Sugestão de quebra do épico](docs/produto/sugestao-quebra-epico-taxonomia.md)

## Próximo passo recomendado

Consolidar as ADRs em torno de quatro frentes: arquitetura, backend, experiência de usuário e governança de dados.
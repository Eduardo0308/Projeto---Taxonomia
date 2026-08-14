-- Massa mínima de homologacao - Taxonomia
-- Dialeto: PostgreSQL 15+
-- Objetivo: cobrir os tres escopos de classificacao e cenarios basicos de auditoria/status.

BEGIN;

SET search_path TO taxonomia;

-- Origem dos documentos
INSERT INTO tax_origem_documento (origem_id, nome, ativo)
VALUES
  (1, 'Captura manual', TRUE),
  (2, 'Integracao ECM', TRUE),
  (3, 'Migrado legado', TRUE)
ON CONFLICT (origem_id) DO NOTHING;

-- Canais de entrada
INSERT INTO tax_canal_entrada (canal_id, nome, ativo)
VALUES
  (1, 'Portal Taxonomia', TRUE),
  (2, 'Integracao API', TRUE),
  (3, 'Batch legado', TRUE)
ON CONFLICT (canal_id) DO NOTHING;

-- Produtos
INSERT INTO tax_produto (produto_id, nome, ativo)
VALUES
  (1, 'Contas', TRUE),
  (2, 'Seguros', TRUE),
  (3, 'Cadastro', TRUE)
ON CONFLICT (produto_id) DO NOTHING;

-- Processos
INSERT INTO tax_processo (processo_id, codigo_processo, nome, produto_id, ativo)
VALUES
  (10, '78',  'Abertura de conta',                1, TRUE),
  (11, '79',  'Adesao a cesta de servicos',       1, TRUE),
  (20, '180', 'Contratacao de seguro',            2, TRUE),
  (30, '250', 'Cadastro e atualizacao cadastral', 3, TRUE)
ON CONFLICT (processo_id) DO NOTHING;

-- Clientes de teste
INSERT INTO tax_cliente (cliente_id, tipo_pessoa)
VALUES
  ('12345678901', 'PF'),
  ('99887766000199', 'PJ')
ON CONFLICT (cliente_id) DO NOTHING;

-- Tipos documentais / ICORs de teste
INSERT INTO tax_tipo_documento (tipo_documento_id, icor_codigo, nome, categoria_id, ativo)
VALUES
  (1001, 61,   'Cadastro de Pessoa Fisica',                 1, TRUE),
  (1002, 62,   'RG sem CPF',                                1, TRUE),
  (1003, 3001, 'Termo de Opcao a Cesta de Servicos',        2, TRUE),
  (1004, 4001, 'Contrato de Servicos Financeiros',          2, TRUE),
  (1005, 9001, 'Politica de Seguranca da Informacao',       3, TRUE),
  (1006, 9002, 'Relatorio Anual da Diretoria',              3, TRUE)
ON CONFLICT (tipo_documento_id) DO NOTHING;

-- Documentos de homologacao cobrindo os 3 escopos
INSERT INTO tax_documento (
  documento_id,
  titulo_documento,
  produto_id,
  processo_id,
  tipo_documento_id,
  cliente_id,
  status_codigo,
  origem_id,
  canal_id,
  agencia,
  conta,
  data_criacao,
  usuario_criacao,
  digitizado,
  hash_documento
)
VALUES
  (
    'DOC-TP-0001',
    'RG do cliente PF',
    NULL,
    NULL,
    1002,
    '12345678901',
    0,
    1,
    1,
    NULL,
    NULL,
    TIMESTAMP '2026-08-07 09:00:00',
    'homologacao.taxonomia',
    FALSE,
    'hash-doc-tp-0001'
  ),
  (
    'DOC-TP-0002',
    'Termo de Opcao a Cesta de Servicos',
    1,
    11,
    1003,
    '12345678901',
    10,
    2,
    2,
    '1234',
    '00012345-6',
    TIMESTAMP '2026-08-07 09:10:00',
    'integracao.ecm',
    TRUE,
    'hash-doc-tp-0002'
  ),
  (
    'DOC-TP-0003',
    'Politica de Seguranca da Informacao',
    NULL,
    NULL,
    1005,
    NULL,
    9,
    3,
    1,
    NULL,
    NULL,
    TIMESTAMP '2026-08-07 09:20:00',
    'sistema.taxonomia',
    FALSE,
    'hash-doc-tp-0003'
  ),
  (
    'DOC-TP-0004',
    'Contrato de Servicos Financeiros PJ',
    1,
    10,
    1004,
    '99887766000199',
    19,
    2,
    2,
    '4321',
    '00099887-7',
    TIMESTAMP '2026-08-07 09:30:00',
    'homologacao.taxonomia',
    TRUE,
    'hash-doc-tp-0004'
  )
ON CONFLICT (documento_id) DO NOTHING;

-- Historico de status
INSERT INTO tax_documento_status_hist (
  hist_id,
  documento_id,
  status_codigo,
  data_evento,
  usuario_evento,
  observacao
)
VALUES
  (1, 'DOC-TP-0001', 0,  TIMESTAMP '2026-08-07 09:00:00', 'homologacao.taxonomia', 'Criacao com classificacao pessoal'),
  (2, 'DOC-TP-0002', 9,  TIMESTAMP '2026-08-07 09:10:00', 'integracao.ecm', 'Entrada em analise'),
  (3, 'DOC-TP-0002', 10, TIMESTAMP '2026-08-07 09:12:00', 'integracao.ecm', 'Documento validado e certificado'),
  (4, 'DOC-TP-0003', 9,  TIMESTAMP '2026-08-07 09:20:00', 'sistema.taxonomia', 'Documento organizacional em analise'),
  (5, 'DOC-TP-0004', 19, TIMESTAMP '2026-08-07 09:30:00', 'homologacao.taxonomia', 'Documento PJ inativado para teste de governanca')
ON CONFLICT (hist_id) DO NOTHING;

-- Auditoria minima
INSERT INTO tax_documento_auditoria (
  audit_id,
  documento_id,
  acao,
  data_evento,
  usuario_evento,
  payload_diferencas
)
VALUES
  (1, 'DOC-TP-0001', 'CRIACAO',         TIMESTAMP '2026-08-07 09:00:00', 'homologacao.taxonomia', '{"categoria":"Pessoal","tipo_documento":"RG sem CPF"}'),
  (2, 'DOC-TP-0002', 'CRIACAO',         TIMESTAMP '2026-08-07 09:10:00', 'integracao.ecm',       '{"categoria":"Negocio","produto":"Contas","processo":"Adesao a cesta de servicos"}'),
  (3, 'DOC-TP-0002', 'MUDANCA_STATUS',  TIMESTAMP '2026-08-07 09:12:00', 'integracao.ecm',       '{"status_anterior":9,"status_novo":10}'),
  (4, 'DOC-TP-0003', 'CRIACAO',         TIMESTAMP '2026-08-07 09:20:00', 'sistema.taxonomia',    '{"categoria":"Organizacao","tipo_documento":"Politica de Seguranca da Informacao"}'),
  (5, 'DOC-TP-0004', 'CRIACAO',         TIMESTAMP '2026-08-07 09:30:00', 'homologacao.taxonomia','{"categoria":"Negocio","cliente_tipo":"PJ","status":"Inativo"}')
ON CONFLICT (audit_id) DO NOTHING;

COMMIT;

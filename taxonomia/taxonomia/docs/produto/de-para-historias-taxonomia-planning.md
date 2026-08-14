# De-para de histórias para planning

Data: 2026-08-03
Objetivo: mostrar como as histórias originais foram quebradas para planejamento incremental.

## 1) De-para principal (original -> novas)

| História original | Título original (resumo) | Foi separada em |
|---|---|---|
| GEPLF-11867 | Interface de parametrização de produtos | TAX-03, TAX-04, TAX-07, TAX-08, TAX-11 |
| GEPLF-11868 | Interface de parametrização de processos | TAX-03, TAX-05, TAX-09, TAX-11 |
| GEPLF-11869 | Interface de parametrização de ICORs | TAX-03, TAX-06, TAX-10, TAX-11 |
| GEPLF-11870 | Microsserviço CRUD de taxonomia | TAX-01, TAX-02, TAX-03, TAX-04, TAX-05, TAX-06, TAX-11 |

## 2) De-para inverso (nova -> origem)

| Nova história | Origem nas histórias anteriores |
|---|---|
| TAX-01 | GEPLF-11870 |
| TAX-02 | GEPLF-11870 |
| TAX-03 | GEPLF-11867, GEPLF-11868, GEPLF-11869, GEPLF-11870 |
| TAX-04 | GEPLF-11867, GEPLF-11870 |
| TAX-05 | GEPLF-11868, GEPLF-11870 |
| TAX-06 | GEPLF-11869, GEPLF-11870 |
| TAX-07 | GEPLF-11867 |
| TAX-08 | GEPLF-11867 |
| TAX-09 | GEPLF-11868 |
| TAX-10 | GEPLF-11869 |
| TAX-11 | GEPLF-11867, GEPLF-11868, GEPLF-11869, GEPLF-11870 |

## 3) Leitura rápida para planning

- GEPLF-11867 (Produtos) foi quebrada em 5 frentes: auditoria transversal, backend de produto, consulta de produto, manutenção de produto e validação integrada.
- GEPLF-11868 (Processos) foi quebrada em 4 frentes: auditoria transversal, backend de processo, tela de processo e validação integrada.
- GEPLF-11869 (ICOR) foi quebrada em 4 frentes: auditoria transversal, backend de ICOR, tela de ICOR e validação integrada.
- GEPLF-11870 (Microsserviço) foi quebrada em 7 frentes: contrato, segurança, auditoria, backend de produto, backend de processo, backend de ICOR e validação integrada.

## 4) Sugestão de uso na planning

1. Planejar primeiro TAX-01, TAX-02 e TAX-03 para reduzir risco de integração.
2. Priorizar a primeira entrega de valor visível com TAX-04 + TAX-07 + TAX-08 (Produto ponta a ponta).
3. Sequenciar Processo e ICOR em seguida com reuso de padrão (TAX-05/09 e TAX-06/10).
4. Encerrar a onda com TAX-11 para validação executiva de consistência.

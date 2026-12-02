-- LocadoraGames - 05_manipulacao.sql
-- Execute somente depois de registrar/executar as consultas Q01 a Q12.
-- Este arquivo altera e exclui dados. Execute uma unica vez no estado inicial.

-- ============================================================
-- UPDATE 1 - Alteracao individual: atualizar telefone de um cliente.
-- ============================================================
SELECT id_cliente, nome, telefone
FROM cliente
WHERE id_cliente = 6;

UPDATE cliente
SET telefone = '(18) 99777-7777'
WHERE id_cliente = 6;

SELECT id_cliente, nome, telefone
FROM cliente
WHERE id_cliente = 6;

-- ============================================================
-- UPDATE 2 - Alterar varios registros por uma condicao:
-- acrescentar R$ 1,00 a diaria de todos os jogos.
-- ============================================================
SELECT id_produto, nome, tipo, valor_diaria
FROM produto
WHERE tipo = 'JOGO'
ORDER BY id_produto;

UPDATE produto
SET valor_diaria = valor_diaria + 1.00
WHERE tipo = 'JOGO';

SELECT id_produto, nome, tipo, valor_diaria
FROM produto
WHERE tipo = 'JOGO'
ORDER BY id_produto;

-- ============================================================
-- UPDATE 3 - Alteracao com calculo:
-- aumentar em 10% a diaria atual dos consoles.
-- Os valores historicos em ITEM_LOCACAO nao sao modificados.
-- ============================================================
SELECT id_produto, nome, tipo, valor_diaria
FROM produto
WHERE tipo = 'CONSOLE'
ORDER BY id_produto;

UPDATE produto
SET valor_diaria = ROUND(valor_diaria * 1.10, 2)
WHERE tipo = 'CONSOLE';

SELECT id_produto, nome, tipo, valor_diaria
FROM produto
WHERE tipo = 'CONSOLE'
ORDER BY id_produto;

-- ============================================================
-- DELETE 1 - Excluir cliente sem locacoes relacionadas.
-- ============================================================
SELECT *
FROM cliente
WHERE id_cliente = 6;

DELETE FROM cliente
WHERE id_cliente = 6;

SELECT *
FROM cliente
WHERE id_cliente = 6;

-- ============================================================
-- DELETE 2 - Excluir funcionario sem locacoes relacionadas.
-- ============================================================
SELECT *
FROM funcionario
WHERE id_funcionario = 5;

DELETE FROM funcionario
WHERE id_funcionario = 5;

SELECT *
FROM funcionario
WHERE id_funcionario = 5;

-- ============================================================
-- DELETE 3 - Demonstrar tratamento de dependencia entre tabelas.
-- Primeiro sao removidos os itens da locacao 6; depois a locacao.
-- ============================================================
SELECT *
FROM locacao
WHERE id_locacao = 6;

SELECT *
FROM item_locacao
WHERE id_locacao = 6;

DELETE FROM item_locacao
WHERE id_locacao = 6;

SELECT *
FROM item_locacao
WHERE id_locacao = 6;

DELETE FROM locacao
WHERE id_locacao = 6;

SELECT *
FROM locacao
WHERE id_locacao = 6;

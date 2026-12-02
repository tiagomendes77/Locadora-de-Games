-- LocadoraGames - 04_consultas.sql
-- Execute depois de 01_estrutura.sql, 02_alteracoes.sql e 03_dados.sql.
-- Estas consultas representam o estado inicial da carga de dados.

-- Q01 - Quais clientes estao cadastrados e quais sao seus dados de contato?
-- Filtros: comparacao e ILIKE.
SELECT id_cliente, nome, email, telefone
FROM cliente
WHERE id_cliente >= 1
  AND email ILIKE '%@%'
ORDER BY nome;

-- Q02 - Quais produtos estao cadastrados, seus tipos e valores de diaria?
-- Filtro: IN.
SELECT id_produto, nome, tipo, valor_diaria
FROM produto
WHERE tipo IN ('JOGO', 'CONSOLE')
ORDER BY tipo, nome;

-- Q03 - Quais locacoes foram realizadas durante outubro de 2026?
-- Filtros: comparacoes e AND.
SELECT id_locacao, id_cliente, id_funcionario,
       data_locacao, data_prevista_devolucao, data_devolucao
FROM locacao
WHERE data_locacao >= DATE '2026-10-01'
  AND data_locacao <= DATE '2026-10-31'
ORDER BY data_locacao;

-- Q04 - Quais locacoes ainda nao possuem data efetiva de devolucao?
-- Filtro: IS NULL.
SELECT id_locacao, id_cliente, data_locacao, data_prevista_devolucao
FROM locacao
WHERE data_devolucao IS NULL
ORDER BY data_prevista_devolucao;

-- Q05 - Quais sao os tres produtos com maior valor de diaria?
-- Recursos: ORDER BY e LIMIT.
SELECT id_produto, nome, tipo, valor_diaria
FROM produto
ORDER BY valor_diaria DESC
LIMIT 3;

-- Q06 - Quais locacoes foram realizadas, por quais clientes e atendidas por quais funcionarios?
-- INNER JOIN entre tres tabelas.
SELECT l.id_locacao,
       c.nome AS cliente,
       f.nome AS funcionario,
       l.data_locacao,
       l.data_prevista_devolucao,
       l.data_devolucao
FROM locacao AS l
INNER JOIN cliente AS c
    ON c.id_cliente = l.id_cliente
INNER JOIN funcionario AS f
    ON f.id_funcionario = l.id_funcionario
ORDER BY l.id_locacao;

-- Q07 - Quais produtos foram incluidos em cada locacao e qual diaria foi aplicada?
-- INNER JOIN entre quatro tabelas.
SELECT l.id_locacao,
       c.nome AS cliente,
       p.nome AS produto,
       p.tipo,
       i.valor_diaria AS valor_diaria_aplicado
FROM item_locacao AS i
INNER JOIN locacao AS l
    ON l.id_locacao = i.id_locacao
INNER JOIN cliente AS c
    ON c.id_cliente = l.id_cliente
INNER JOIN produto AS p
    ON p.id_produto = i.id_produto
ORDER BY l.id_locacao, p.nome;

-- Q08 - Quais produtos ainda nao aparecem em nenhuma locacao?
-- LEFT JOIN que demonstra produto sem correspondencia em ITEM_LOCACAO.
SELECT p.id_produto, p.nome, p.tipo
FROM produto AS p
LEFT JOIN item_locacao AS i
    ON i.id_produto = p.id_produto
WHERE i.id_item_locacao IS NULL
ORDER BY p.nome;

-- Q09 - Quantas vezes cada produto apareceu nas locacoes?
-- Agregacao: COUNT. O LEFT JOIN tambem mostra produtos nunca alugados.
SELECT p.id_produto,
       p.nome,
       COUNT(i.id_item_locacao) AS vezes_alugado
FROM produto AS p
LEFT JOIN item_locacao AS i
    ON i.id_produto = p.id_produto
GROUP BY p.id_produto, p.nome
ORDER BY vezes_alugado DESC, p.nome;

-- Q10 - Qual a quantidade e a faixa de valores de diaria por tipo de produto?
-- Agregacoes: COUNT, AVG, MIN e MAX.
SELECT tipo,
       COUNT(*) AS quantidade_produtos,
       ROUND(AVG(valor_diaria), 2) AS media_diaria,
       MIN(valor_diaria) AS menor_diaria,
       MAX(valor_diaria) AS maior_diaria
FROM produto
GROUP BY tipo
ORDER BY tipo;

-- Q11 - Quais produtos apareceram em mais de uma locacao?
-- GROUP BY com filtro de grupos por HAVING.
SELECT p.id_produto,
       p.nome,
       COUNT(i.id_item_locacao) AS vezes_alugado
FROM produto AS p
INNER JOIN item_locacao AS i
    ON i.id_produto = p.id_produto
GROUP BY p.id_produto, p.nome
HAVING COUNT(i.id_item_locacao) > 1
ORDER BY vezes_alugado DESC, p.nome;

-- Q12 - Quais produtos possuem valor de diaria acima da media do catalogo?
-- Consulta adicional com subconsulta.
SELECT id_produto, nome, tipo, valor_diaria
FROM produto
WHERE valor_diaria > (
    SELECT AVG(valor_diaria)
    FROM produto
)
ORDER BY valor_diaria DESC;

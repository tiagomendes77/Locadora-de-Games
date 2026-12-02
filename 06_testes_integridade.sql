
-- TESTE 1 rejeicao por violacao da restricao UNIQUE de cliente.email.
INSERT INTO cliente (nome, email, telefone)
VALUES ('Cliente Duplicado', 'ana@email.com', NULL);

-- TESTE 2 rejeicao por violacao da chave estrangeira fk_locacao_cliente.
INSERT INTO locacao (
    id_cliente,
    id_funcionario,
    data_locacao,
    data_prevista_devolucao
) VALUES (
    9999,
    1,
    DATE '2026-11-01',
    DATE '2026-11-03'
);

-- TESTE 3 rejeicao por violacao de NOT NULL em cliente.nome.
INSERT INTO cliente (nome, email, telefone)
VALUES (NULL, 'teste.notnull@email.com', NULL);

-- TESTE 4 rejeicao por violacao da restricao ck_produto_tipo.
INSERT INTO produto (nome, tipo, valor_diaria)
VALUES ('Produto Invalido', 'OUTRO', 10.00);

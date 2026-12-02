

CREATE TABLE cliente (
    id_cliente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefone VARCHAR(20)
);

CREATE TABLE funcionario (
    id_funcionario INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE produto (
    id_produto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    valor_diaria NUMERIC(10,2) NOT NULL,
    CONSTRAINT ck_produto_valor_diaria CHECK (valor_diaria > 0)
);

CREATE TABLE locacao (
    id_locacao INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cliente INTEGER NOT NULL,
    id_funcionario INTEGER NOT NULL,
    data_locacao DATE NOT NULL,
    data_prevista_devolucao DATE NOT NULL,
    data_devolucao DATE,

    CONSTRAINT fk_locacao_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente)
        ON DELETE RESTRICT ON UPDATE RESTRICT,

    CONSTRAINT fk_locacao_funcionario
        FOREIGN KEY (id_funcionario)
        REFERENCES funcionario (id_funcionario)
        ON DELETE RESTRICT ON UPDATE RESTRICT,

    CONSTRAINT ck_data_prevista
        CHECK (data_prevista_devolucao >= data_locacao),

    CONSTRAINT ck_data_devolucao
        CHECK (data_devolucao IS NULL OR data_devolucao >= data_locacao)
);

CREATE TABLE item_locacao (
    id_item_locacao INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_locacao INTEGER NOT NULL,
    id_produto INTEGER NOT NULL,
    valor_diaria NUMERIC(10,2) NOT NULL,

    CONSTRAINT fk_item_locacao
        FOREIGN KEY (id_locacao)
        REFERENCES locacao (id_locacao)
        ON DELETE RESTRICT ON UPDATE RESTRICT,

    CONSTRAINT fk_item_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto)
        ON DELETE RESTRICT ON UPDATE RESTRICT,

    CONSTRAINT ck_item_valor_diaria
        CHECK (valor_diaria > 0)
);

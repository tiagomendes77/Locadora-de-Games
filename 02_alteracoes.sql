                                                  -- LocadoraGames - 02_alteracoes.sql
--1: restringe os tipos de produto aos valores permitidos.
ALTER TABLE produto
ADD CONSTRAINT ck_produto_tipo
CHECK (tipo IN ('JOGO', 'CONSOLE'));

--2: impede repetir o mesmo produto na mesma locacao.
ALTER TABLE item_locacao
ADD CONSTRAINT uq_item_locacao_produto
UNIQUE (id_locacao, id_produto);

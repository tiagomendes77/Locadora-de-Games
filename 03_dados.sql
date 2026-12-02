
INSERT INTO cliente  (nome, email, telefone) VALUES
('Ana Martins', 'ana@email.com', '(18) 99111-1111'),
('Bruno Lima', 'bruno@email.com', '(18) 99222-2222'),
('Carla Souza', 'carla@email.com', '(18) 99333-3333'),
('Diego Santos', 'diego@email.com',  '(18) 99444-4444'),
('Elisa Oliveira',  'elisa@email.com', NULL),
('Fernanda Costa', 'fernanda@email.com', '(18) 99666-6666');

INSERT INTO funcionario  (nome, email) VALUES
('Marcos Almeida',  'marcos@locadora.com'),
('Julia Ferreira',  'julia@locadora.com'),
('Pedro Ribeiro', 'pedro@locadora.com'),
('Renata Alves',  'renata@locadora.com'),
('Lucas Mendes', 'lucas@locadora.com');
  


INSERT INTO produto  (nome, tipo, valor_diaria) VALUES
('FIFA 25', 'JOGO', 8.50),
('Minecraft',  'JOGO', 6.00),
('Mario Kart 8', 'JOGO', 7.00),
('The Last of Us',  'JOGO', 9.00),
('PlayStation 5', 'CONSOLE', 35.00),
('Xbox Series S', 'CONSOLE', 30.00),
('Nintendo Switch', 'CONSOLE', 28.00);


INSERT INTO locacao (
    id_cliente,
    id_funcionario,
    data_locacao,
    data_prevista_devolucao,
    data_devolucao
) VALUES
(1, 1, DATE '2026-10-01', DATE '2026-10-04', DATE '2026-10-04'),
(2, 2, DATE '2026-10-05', DATE '2026-10-08', NULL),
(1, 3, DATE '2026-10-07', DATE '2026-10-10', DATE '2026-10-11'),
(3, 1, DATE '2026-10-10', DATE '2026-10-13', DATE '2026-10-12'),
(4, 4, DATE '2026-10-15', DATE '2026-10-18', NULL),
(5, 2, DATE '2026-10-20', DATE '2026-10-23', NULL);

INSERT INTO item_locacao (id_locacao, id_produto, valor_diaria) VALUES
(1, 1, 8.50),
(1, 5, 35.00),
(2, 2, 6.00),
(2, 3, 7.00),
(2, 6, 30.00),
(3, 1, 8.50),
(3, 4, 9.00),
(4, 5, 35.00),
(4, 2, 6.00),
(5, 3, 7.00),
(6, 1, 8.50),
(6, 6, 30.00);

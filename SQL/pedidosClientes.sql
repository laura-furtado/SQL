-- =====================================================
-- NOVOS PEDIDOS PARA CLIENTES JÁ EXISTENTES
-- COM ITENS DE PEDIDO CONSISTENTES
-- =====================================================

-- Cliente 1 - Fernanda Alves
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-14', 450.00, 1);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 5, 450.00, 1, 450.00);


INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-15', 1010.00, 1);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 2, 650.00, 1, 650.00),
(@pedido_id, 3, 180.00, 1, 180.00),
(@pedido_id, 13, 160.00, 1, 160.00),
(@pedido_id, 7, 20.00, 1, 20.00);


-- Cliente 2 - Ricardo Gomes
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-16', 940.00, 2);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 6, 780.00, 1, 780.00),
(@pedido_id, 13, 160.00, 1, 160.00);


INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-17', 360.00, 2);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 3, 180.00, 2, 360.00);


-- Cliente 3 - Patrícia Rocha
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-18', 160.00, 3);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 13, 160.00, 1, 160.00);


INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-19', 220.00, 3);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 7, 220.00, 1, 220.00);


-- Cliente 4 - Marcos Vinícius
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-20', 980.00, 4);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 15, 980.00, 1, 980.00);


-- Cliente 5 - Juliana Martins
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-21', 500.00, 5);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 9, 340.00, 1, 340.00),
(@pedido_id, 13, 160.00, 1, 160.00);


INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-22', 780.00, 5);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 6, 780.00, 1, 780.00);


-- Cliente 6 - Roberto Nunes
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-23', 1050.00, 6);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 12, 890.00, 1, 890.00),
(@pedido_id, 13, 160.00, 1, 160.00);


-- Cliente 7 - Camila Freitas
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-24', 220.00, 7);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 7, 220.00, 1, 220.00);


INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-25', 340.00, 7);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 3, 180.00, 1, 180.00),
(@pedido_id, 13, 160.00, 1, 160.00);


-- Cliente 8 - Eduardo Pires
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-26', 160.00, 8);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 13, 160.00, 1, 160.00);


-- Cliente 9 - Larissa Melo
INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-27', 890.00, 9);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 12, 890.00, 1, 890.00);


INSERT INTO pedido (data, valor_total, cliente_id)
VALUES ('2026-04-28', 450.00, 9);

SET @pedido_id = LAST_INSERT_ID();

INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(@pedido_id, 5, 450.00, 1, 450.00);

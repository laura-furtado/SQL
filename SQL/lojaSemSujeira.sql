create database lojaSemSujeira;

use lojasemsujeira;

CREATE TABLE produto (
    produto_id INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL DEFAULT 0,
    PRIMARY KEY (produto_id)
);

CREATE TABLE cliente (
    cliente_id INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    rua VARCHAR(100),
    numero VARCHAR(10),
    bairro VARCHAR(50),
    PRIMARY KEY (cliente_id)
);

CREATE TABLE telefone (
    telefone_id INT AUTO_INCREMENT,
    telefone VARCHAR(20),
    cliente_id INT,
    PRIMARY KEY (telefone_id),
    FOREIGN KEY (cliente_id) REFERENCES cliente(cliente_id)
);

CREATE TABLE pedido (
    pedido_id INT AUTO_INCREMENT,
    data DATE NOT NULL DEFAULT (CURRENT_DATE),
    valor_total DECIMAL(10,2) NOT NULL DEFAULT 0,
    cliente_id INT NOT NULL,
    PRIMARY KEY (pedido_id),
    FOREIGN KEY (cliente_id) REFERENCES cliente(cliente_id)
);

CREATE TABLE item_pedido (
    pedido_id INT,
    produto_id INT,
    preco DECIMAL(10,2) NOT NULL,
    quantidade INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (pedido_id, produto_id),
    FOREIGN KEY (pedido_id) REFERENCES pedido(pedido_id),
    FOREIGN KEY (produto_id) REFERENCES produto(produto_id)
);



insert into cliente (nome, cpf, email, rua, numero, bairro)
values
('João Silva',	'11111111111',	'joao@email.com',	'Avenida Afonso Pena', '1200', 'Centro'),
('Maria Souza',	'22222222222',	'maria@email.com',	'Rua dos Timbiras',	'850',	'Funcionários'),
('Pedro Lima Silva',	'33333333333',	'pedro@email.com',	'Avenida do Contorno',	'5400',	'Savassi'),
('Ana Costa',	'44444444444',	'ana@email.com',	'Rua da Bahia',	'2300',	'Lourdes'),
('Carlos Mendes',	'55555555555',	'carlos@email.com',	'Avenida Amazonas',	'3200',	'Prado');

select * from cliente;

insert into telefone(telefone, telefone_id)
values
('31999990001', 1),
('31999990002', 2),
('31999990003', 3),
('31999990004', 4),
('31999990005', 5);

insert into produto (nome, valor, estoque)
values
('Geladeira',	3200.00,	8),
('Micro-ondas',	650.00,	15),
('Liquidificador',	180.00,	20),
('Máquina de Lavar',	2800.00,	6),
('Air Fryer',	450.00,	12);

select * from produto;

insert into item_pedido (pedido_id, produto_id, subtotal, quantidade, preco)
values
(1, 1, 3200.00, 1, 3200.00),
(1, 2, 650.00, 1, 650),
(2, 4, 2800.00, 1, 2800.00),
(2, 5, 450.00, 1, 450.00),
(3, 3, 180.00, 1, 180.00);

select * from item_pedido;

insert into pedido (data, valor_total, cliente_id) 
values
('2026-03-25', 3850.00, 1),
('2026-03-26', 3250.00, 2),
('2026-03-27', 180, 3);


select * from pedido;


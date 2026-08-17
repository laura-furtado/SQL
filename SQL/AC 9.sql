-- =====================================================
-- CRIAR BANCO
-- =====================================================
CREATE DATABASE loja_nova;
USE loja_nova;

-- =====================================================
-- TABELAS
-- =====================================================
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

-- =====================================================
-- CLIENTES (20)
-- =====================================================
INSERT INTO cliente (nome, cpf, email, rua, numero, bairro) VALUES
('Fernanda Alves', '66666666666', 'fernanda@email.com', 'Rua Curitiba', '145', 'Centro'),
('Ricardo Gomes', '77777777777', 'ricardo@email.com', 'Av. Cristóvão Colombo', '980', 'Funcionários'),
('Patrícia Rocha', '88888888888', 'patricia@email.com', 'Rua Alagoas', '410', 'Savassi'),
('Marcos Vinícius', '99999999999', 'marcos@email.com', 'Rua Rio Grande do Norte', '1220', 'Funcionários'),
('Juliana Martins', '10101010101', 'juliana@email.com', 'Av. Brasil', '350', 'Santa Efigênia'),
('Roberto Nunes', '12121212121', 'roberto@email.com', 'Rua dos Aimorés', '780', 'Lourdes'),
('Camila Freitas', '13131313131', 'camila@email.com', 'Rua Tupis', '560', 'Centro'),
('Eduardo Pires', '14141414141', 'eduardo@email.com', 'Av. Silva Lobo', '2100', 'Nova Suíça'),
('Larissa Melo', '15151515151', 'larissa@email.com', 'Rua Maranhão', '920', 'Santa Efigênia'),
('Gustavo Ribeiro', '16161616161', 'gustavo@email.com', 'Rua Padre Rolim', '615', 'Santa Efigênia'),
('Bianca Castro', '17171717171', 'bianca@email.com', 'Av. Prudente de Morais', '1800', 'Cidade Jardim'),
('Henrique Faria', '18181818181', 'henrique@email.com', 'Rua Espírito Santo', '333', 'Centro'),
('Tatiane Lopes', '19191919191', 'tatiane@email.com', 'Rua Gonçalves Dias', '470', 'Funcionários'),
('Renato Barbosa', '20202020202', 'renato@email.com', 'Av. Raja Gabaglia', '2500', 'Estoril'),
('Simone Duarte', '21212121212', 'simone@email.com', 'Rua Sergipe', '690', 'Savassi'),
('Leandro Teixeira', '23232323232', 'leandro@email.com', 'Rua Ituiutaba', '122', 'Prado'),
('Vanessa Amaral', '24242424242', 'vanessa@email.com', 'Av. do Contorno', '7600', 'Santo Agostinho'),
('Fábio Moreira', '25252525252', 'fabio@email.com', 'Rua Platina', '410', 'Prado'),
('Cristiane Moura', '26262626262', 'cristiane@email.com', 'Rua dos Guajajaras', '1500', 'Barro Preto'),
('Paulo Sérgio', '27272727272', 'paulo@email.com', 'Av. Teresa Cristina', '980', 'Prado');

-- =====================================================
-- TELEFONES
-- =====================================================
INSERT INTO telefone (telefone, cliente_id) VALUES
('31991110001',1),('31991110002',2),('31991110003',3),('31991110004',4),('31991110005',5),
('31991110006',6),('31991110007',7),('31991110008',8),('31991110009',9),('31991110010',10),
('31991110011',11),('31991110012',12),('31991110013',13),('31991110014',14),('31991110015',15),
('31991110016',16),('31991110017',17),('31991110018',18),('31991110019',19),('31991110020',20);

-- =====================================================
-- PRODUTOS (15)
-- =====================================================
INSERT INTO produto (nome, valor, estoque) VALUES
('Geladeira', 3200.00, 8),
('Micro-ondas', 650.00, 15),
('Liquidificador', 180.00, 20),
('Máquina de Lavar', 2800.00, 6),
('Air Fryer', 450.00, 12),
('Forno Elétrico', 780.00, 9),
('Ventilador', 220.00, 18),
('Aspirador de Pó', 560.00, 11),
('Batedeira', 340.00, 14),
('Cafeteira', 290.00, 13),
('Fogão 4 Bocas', 1450.00, 5),
('Purificador de Água', 890.00, 7),
('Sanduicheira', 160.00, 20),
('Freezer Horizontal', 2700.00, 4),
('Cooktop', 980.00, 6);

-- =====================================================
-- PEDIDOS (13)
-- =====================================================
INSERT INTO pedido (data, valor_total, cliente_id) VALUES
('2026-04-01', 3850.00, 1),
('2026-04-02', 3250.00, 2),
('2026-04-03', 180.00, 3),
('2026-04-04', 1160.00, 4),
('2026-04-05', 1815.00, 5),
('2026-04-06', 630.00, 6),
('2026-04-07', 3225.00, 7),
('2026-04-08', 175.00, 8),
('2026-04-09', 1200.00, 9),
('2026-04-10', 780.00, 10),
('2026-04-11', 1540.00, 11),
('2026-04-12', 190.00, 12),
('2026-04-13', 3325.00, 13);

-- =====================================================
-- ITENS DOS PEDIDOS (CONSISTENTES)
-- =====================================================
INSERT INTO item_pedido (pedido_id, produto_id, preco, quantidade, subtotal) VALUES
(1,1,3200,1,3200),(1,2,650,1,650),
(2,4,2800,1,2800),(2,5,450,1,450),
(3,3,180,1,180),
(4,6,780,1,780),(4,7,220,1,220),(4,13,160,1,160),
(5,11,1450,1,1450),(5,10,290,1,290),(5,15,75,1,75),
(6,9,340,1,340),(6,10,290,1,290),
(7,14,2700,1,2700),(7,13,160,1,160),(7,3,180,1,180),(7,10,185,1,185),
(8,13,175,1,175),
(9,12,890,1,890),(9,9,310,1,310),
(10,6,780,1,780),
(11,15,980,1,980),(11,8,560,1,560),
(12,10,190,1,190),
(13,14,2700,1,2700),(13,13,160,1,160),(13,3,180,1,180),(13,10,285,1,285);

update produto
set estoque = 15;


select * from produto;

alter table produto add status varchar(20) default 'ativo';

-- =====================================================
-- AC 9
-- =====================================================
-- Questão 1
select * from produto;
	
select * from pedido;

-- Questão 2
select nome from produto;
select nome, email from clientes;

-- Questão 3
select * from produto where valor>500;
select * from produto where estoque<10;
select * from pedido where cliente_id = 3;
select * from produto where valor>500 and valor<3000;
select * from cliente where nome like "%Faria%";

-- Questão 4
update produto set valor = 350 where produto_id=7;
update produto set estoque = 50 where produto_id=15;
update produto set valor = 420, estoque = 37 where produto_id=9;
update cliente set email = "dudu@gmail.com" where nome = "Eduardo Pires";
update cliente set rua = "Rua Sete de Setembro", numero = 32, bairro="Sinibaldi" where nome = "Patrícia Rocha";

-- Questão 5
delete from item_pedido where produto_id = 13;
delete from produto where produto_id = 13;

delete from item_pedido where pedido_id = 11 ;
delete from pedido where cliente_id = 11;
delete from telefone where cliente_id = 11;
delete from cliente where cliente_id=11;
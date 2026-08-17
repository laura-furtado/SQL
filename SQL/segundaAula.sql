Create database if not exists loja1;
use loja1;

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
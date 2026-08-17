Create database if not exists loja;
use loja;
create table produto(
produto_id int auto_increment,
nome varchar(100) not null,
valor decimal(10,2) not null,
estoque int not null default 0,
primary key (produto_id)
);
-- nome da coluna TIPO restrição



create table pedido(
pedido_id int auto_increment,
data date not null default (current_date()),
valor_total decimal(10,2) not null default 0,
cliente_id int not null,
primary key (pedido_id),
foreign key (cliente_id) references cliente(cliente_id)
);


create table cliente(
cliente_id int auto_increment,
nome varchar(100) not null,
cpf varchar(11) not null unique,
email varchar(30) not null unique,
primary key (cliente_id)
);
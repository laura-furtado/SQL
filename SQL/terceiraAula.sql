insert into produto(nome, valor, estoque)
values ('teclado', 150.00, 10);

insert into produto(nome, valor)
values ('Webcam', 350.00);

insert into produto(nome, valor, estoque)
values
('Mouse', 200.00, 5),
('Monitor', 600.00, 17),
('Notebook', 5000.00, 20);

insert into cliente (nome, cpf, email, rua, numero, bairro)
values ('Pedro Ivo', '123456789091', 'pivo@gmail.com', 'XV Novembro', '10', 'Horto');

select last_insert_id();

insert into telefone (telefone, cliente_id)
values('3187398482', 1);

select * from produto where valor>500 and estoque>0;

select *from produto
where nome like 'm%';


























create database clinica3;
use clinica3;

create table especialidade(
especialidade_id int auto_increment,
nome varchar(20) not null,
primary key(especialidade_id));

create table paciente(
paciente_id int auto_increment,
nome varchar(20) not null,
cpf varchar(11) not null,
email varchar(20) not null,
telefone varchar(10) not null,
data_nacimento date not null,
primary key(paciente_id));

create table medico(
medico_id int auto_increment,
nome varchar(20) not null,
crm varchar(10) not null,
especialidade_id int not null,
primary key(medico_id),
foreign key(especialidade_id) references especialidade(especialidade_id));

alter table medico
add telefone varchar(20) not null;

create table consulta(
consulta_id int auto_increment,
data_consulta date not null,
hora_consulta time not null,
status_consulta varchar(20) not null,
valor decimal(10,2) not null,
paciente_id int not null,
medico_id int not null,
primary key(consulta_id),
foreign key(paciente_id) references paciente(paciente_id),
foreign key (medico_id) references medico(medico_id)
);

create table pagamento(
pagamento_id int auto_increment,
data_pagamento date default (current_date),
valor_pago decimal(10,2) not null,
forma_pagamento varchar(20) not null,
consulta_id int not null,
primary key(pagamento_id),
foreign key(consulta_id) references pagamento(pagamento_id));

create table avaliacao(
avaliacao_id int auto_increment,
nota int not null,
comentario varchar(20),
data_avaliacao date default (current_date),
consulta_id int not null,
primary key(avaliacao_id),
foreign key (consulta_id) references consulta(consulta_id));

alter table paciente add endereco varchar(200) ;
alter table paciente change data_nacimento data_nascimento date not null;
DESCRIBE paciente;

alter table paciente modify cpf varchar(20) not null;

insert into paciente (nome, cpf, email, telefone, data_nascimento, endereco) values
("Cláudio", "134.128.184-23", "claudio@gmail.com", "2535-7814", "2000-02-14", "rua das flores 3"),
("Marina", "109.927.145-45", "marina@gmail.com", "9877-1634", "1998-10-30", "rua das pedras 8"),
("Luís", "837.582.987-23", "luis@gmail.com", "7602-9274", "2014-01-03", "avenida dos morros 14");

insert into especialidade(nome) values
("cardiologia"),
("geral"),
("oftamologista");

insert into medico(nome, crm, telefone, especialidade_id) values
("Luisa", "108-12", "2387-2384", 1),
("João", "273-89", "8163-7592", 2),
("Maria", "345-38", "8662-8628", 3);

insert into consulta (data_consulta, hora_consulta, status_consulta, valor, paciente_id, medico_id) values
('2026-07-15', '09:00:00', 'agendado', 350.00, 1, 3),
('2026-07-16', '14:30:00', 'agendado', 180.00, 2, 1),
('2026-06-01', '10:00:00', 'realizada', 620.00, 3, 2);

update consulta
set status_consulta = "realizada" 
where consulta_id =1;

insert into pagamento (data_pagamento, valor_pago, forma_pagamento, consulta_id) values
("2026-02-10", 400.90, "pix", 1),
("2026-05-20", 200.10, "crédito", 2),
("2025-06-11", 300, "dinheiro", 2);

select * from pagamento;

delete from pagamento
where forma_pagamento = "dinheiro";

select * from consulta;

select nome, email, telefone from paciente
where nome like "%a%"
order by nome asc;

-- nome do paciente, nome do médico, especialidade do médico e valor da consulta. 
-- Exiba apenas as consultas com status 'realizada', ordenando pelo valor da 
-- consulta do maior para o menor.

select p.nome as nome_paciente, m.nome as nome_medico, e.nome as especialidade, c.valor from consulta c
inner join paciente p on c.paciente_id = p.paciente_id
inner join medico m on c.medico_id = m.medico_id
inner join especialidade e on m.especialidade_id = e.especialidade_id
where status_consulta = "realizada"
order by valor desc;

-- O financeiro quer saber o total pago por cada forma de pagamento. 
-- Elabore uma consulta que mostre a forma de pagamento e o total recebido, 
-- exibindo apenas as formas cujo total seja superior a R$ 150,00.

select forma_pagamento, sum(valor_pago) as total_pago from pagamento
group by forma_pagamento
having total_pago>150.00;


-- A diretoria quer identificar as consultas cujo valor seja maior
-- que o valor médio de todas as consultas cadastradas. Liste a data da consulta, 
-- o nome do paciente e o valor, ordenando do maior valor para o menor.

select c.data_consulta, p.nome, c.valor from consulta c
inner join paciente p on c.paciente_id = p.paciente_id
where valor>(
select avg(valor) as total from consulta);

-- Crie uma VIEW chamada vw_resumo_consultas que reúna: nome do paciente,
-- nome do médico, especialidade, data da consulta, valor e uma coluna calculada
-- chamada faixa_valor que classifique o valor da consulta como:
use clinica3;
create view vw_resumo_consultas as
select p.nome as nome_paciente, m.nome as nome_medico, e.nome as especialidade, c.data_consulta, c.valor, 
case 
when valor< 300 then "baixo"
when valor between 300 and 600 then "médio"
else "alto"
end as faixa_valor from consulta c
inner join paciente p on c.paciente_id = p.paciente_id
inner join medico m on c.medico_id = m.medico_id
inner join especialidade e on m.especialidade_id = e.especialidade_id;


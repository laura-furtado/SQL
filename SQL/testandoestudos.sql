create database clinica2;
use clinica2;

create table especialidade(
nome varchar(100) not null,
especialidade_id int auto_increment,
primary key (especialidade_id));

create table paciente(
paciente_id int auto_increment,
nome varchar(100) not null,
cpf varchar(14) not null,
email varchar(100) not null, 
telefone varchar(20) not null,
data_nascimento date not null default (current_date),
primary key (paciente_id));


create table medico(
medico_id int auto_increment,
nome varchar(100) not null,
crm varchar(20) not null,
telefone varchar(20) not null,
especialidade_id int not null,
primary key (medico_id),
foreign key (especialidade_id) references especialidade (especialidade_id));

create table consulta(
consulta_id int auto_increment,
data_consulta date default (current_date),
hora_consulta time not null,
status_consulta varchar(20),
valor decimal(10,2),
paciente_id int not null,
medico_id int not null,
primary key (consulta_id),
foreign key (medico_id) references medico (medico_id));

create table pagamento(
pagamento_id int auto_increment,
data_pagamento date default (current_date),
valor_pago decimal(10,2) not null,
forma_pagamento varchar(30) not null,
consulta_id int not null,
primary key (pagamento_id),
foreign key (consulta_id) references consulta (consulta_id));

insert into especialidade(nome) values
("Cardiologia"),
("Oftamologia"),
("Clinica geral");

insert into paciente (nome, cpf, email, telefone, data_nascimento) values
("Cláudio", "134.128.184-23", "claudio@gmail.com", "2535-7814", "2000-02-14"),
("Marina", "109.927.145-45", "marina@gmail.com", "9877-1634", "1998-10-30"),
("Luís", "837.582.987-23", "luis@gmail.com", "7602-9274", "2014-01-03");

insert into medico(nome, crm, telefone, especialidade_id) values
("Luisa", "108-12", "2387-2384", 1),
("João", "273-89", "8163-7592", 2),
("Maria", "345-38", "8662-8628", 3);

insert into consulta (data_consulta, hora_consulta, status_consulta, valor, paciente_id, medico_id) values
("2025-02-10", "11:10", "agendado", 400.90, 1, 2),
("2026-05-20", "12:30", "realizada", 200.10, 2, 3),
("2026-03-10", "15:20", "cancelada", 510.00, 3, 1);

insert into pagamento (data_pagamento, valor_pago, forma_pagamento, consulta_id) values
("2026-02-10", 400.90, "pix", 1),
("2026-05-20", 200.10, "crédito", 2),
("2025-06-11", 300, "pix", 2);
select nome from paciente
where nome like '%clá%' ;

-- questão 4 -> FAZER
select pc.nome as nome_paciente, pg.forma_pagamento, pg.valor_pago from paciente pc
inner join pagamento pg on pc.pagamento;

-- questão 5
select forma_pagamento, sum(valor_pago) as total_pago from pagamento
group by forma_pagamento
having total_pago>200;

-- questão 6
select c.data_consulta, c.hora_consulta, p.nome as nome_paciente, m.nome as nome_medico, e.nome as especialidade from consulta c
inner join paciente p on c.paciente_id = p.paciente_id
inner join medico m on c.medico_id = m.medico_id
inner join especialidade e on m.especialidade_id = e.especialidade_id
where status_consulta = "agendado";

-- questão 7
--  Elabore uma consulta que liste as consultas cujo valor  
-- seja maior que o valor médio de todas as consultas cadastradas.
select avg(valor) as media_valor from consulta
where (select valor> avg(valor) as media_valor from consulta group by data_consulta);

-- questão 8
select data_consulta, hora_consulta,
case 
when valor <201 then "baixo"
when valor between 200 and 300 then "médio"
else "alto"
end as faixa_valor
from consulta;

-- questão 9
create view consultas_complexas as
select c.data_consulta, c.hora_consulta, c.valor, c.status_consulta, p.nome as nome_paciente, m.nome as nome_medico, e.nome as especialidade from consulta c
inner join paciente p on c.paciente_id = p.paciente_id
inner join medico m on c.medico_id = m.medico_id
inner join especialidade e on m.especialidade_id = e.especialidade_id;

select * from consultas_complexas;

-- questão 4
select sum(pg.valor_pago) as total_por_cliente, pc.nome as nome_paciente from pagamento pg
inner join consulta c on pg.consulta_id = c.consulta_id
inner join paciente pc on c.paciente_id = pc.paciente_id
group by pc.paciente_id, pc.nome;

-- questão do claude 
select c.data_consulta, c.hora_consulta, m.nome as nome_medico, pg.valor_pago from consulta
inner join medico m on c.medico_id = m.medico_id
left join ;

SELECT
    m.nome              AS nome_medico,
    COUNT(*)            AS consultas_pendentes
FROM medico m
    INNER JOIN consulta c  ON c.medico_id    = m.medico_id
    LEFT  JOIN pagamento p ON p.consulta_id  = c.consulta_id
WHERE c.status_consulta = 'REALIZADA'
  AND p.pagamento_id IS NULL
GROUP BY m.medico_id, m.nome
HAVING consultas_pendentes >= 1
ORDER BY consultas_pendentes DESC;


where status = "realizada";
create database clinica;
use clinica;

create table paciente(
paciente_id int auto_increment,
nome varchar(100) not null,
cpf varchar(14) not null,
email varchar(100) not null,
telefone varchar(20) not null,
data_nascimento date not null,
primary key (paciente_id)
);

create table especialidade(
especialidade_id int auto_increment,
nome varchar(100) not null,
primary key (especialidade_id)
);

create table medico(
medico_id int auto_increment,
nome varchar(100) not null,
crm varchar(20) not null,
telefone varchar(20) not null,
especialidade_id int not null,
primary key (medico_id),
foreign key (especialidade_id) references especialidade(especialidade_id)
);

create table consulta(
consulta_id int auto_increment,
data_consulta date not null,
hora_consulta time,
status_consulta varchar(20),
valor decimal(10,2),
paciente_id int not null,
medico_id int not null,
primary key (consulta_id),
foreign key (paciente_id) references paciente(paciente_id),
foreign key (medico_id) references medico(medico_id)
);

create table pagamento(
pagamento_id int auto_increment,
data_pagamento date not null default (current_date),
valor_pago decimal (10,2),
forma_pagamento varchar(30),
consulta_id int not null,
primary key (pagamento_id),
foreign key (consulta_id) references consulta(consulta_id)
);

insert into especialidade(nome)
values
("cardiologista"),
("neurologista"),
("ortopedista");

insert into paciente(nome, cpf, email, telefone, data_nascimento)
values
("anderson", "123.128.124-98", "anderson@gmail.com", "2546-2534", "2004-08-14"),
("sofia", "323.577.897-08", "sofia@gmail.com", "2389-9756", "2000-04-12"),
("luiza", "294.137.764-65", "luiza@gmail.com", "8755-0832", "2001-07-08");

insert into medico(nome, crm, telefone, especialidade_id)
values
("joão", "crm/mg-124456", "9863-1356", 1),
("claudia", "crm/mg-963679", "2359-0824", 2),
("Maria", "crm/mg-976302", "9864-9074", 3);

insert into consulta(data_consulta, hora_consulta, status_consulta, valor, paciente_id, medico_id)
values
("2026-02-10", "12:30:00", "Realizada", 200.00, 2, 2),
("2026-06-10", "11:30:00", "Agendada", 300.00, 1, 3),
("2026-05-12", "10:30:00", "Cancelada", 200.00, 3, 1);

insert into pagamento (data_pagamento, valor_pago, forma_pagamento, consulta_id)
values
("2026-02-11", 200.00, "crédito", 9),
("2026-06-11", 300.00, "débito", 7),
("2026-05-13", 400.00, "pix", 8);

select nome, paciente_id 
from paciente 
where nome like '%ia%';

select sum(valor_pago)
from pagamento;

select forma_pagamento, valor_pago
from pagamento
where valor_pago >200
group by forma_pagamento
order by valor_pago desc;

-- Estrutura:
SELECT p.nome, SUM(pg.valor_pago) AS total_pago
FROM paciente p
INNER JOIN consulta c ON c.paciente_id = p.paciente_id
INNER JOIN pagamento pg ON pg.consulta_id = c.consulta_id
GROUP BY p.paciente_id, p.nome;

SELECT forma_pagamento, SUM(valor_pago) AS total_pago
FROM pagamento
WHERE valor_pago > 200
GROUP BY forma_pagamento
ORDER BY total_pago DESC;

-- questão 6
select c.data_consulta, c.hora_consulta, p.nome as nome_paciente, m.nome as nome_medico, e.nome as especialidade
from consulta c 
INNER JOIN paciente p ON c.paciente_id = p.paciente_id
inner join medico m on c.medico_id = m.medico_id
inner join especialidade e on m.especialidade_id = e.especialidade_id
where c.status_consulta = "Agendada";

-- questão 7
select data_consulta, hora_consulta, valor
from consulta
where valor> (select avg(valor) from consulta);

-- questão 8
select data_consulta, hora_consulta
from consulta 
where 
CASE
    WHEN condição1 THEN 'resultado1'
    WHEN condição2 THEN 'resultado2'
    ELSE 'resultado padrão'
END AS nome_da_coluna;

SELECT 
    consulta_id,
    valor,
    CASE
        WHEN valor < 150 THEN 'BAIXO'
        WHEN valor BETWEEN 150 AND 200 THEN 'MÉDIO'
        ELSE 'ALTO'
    END AS classificacao
FROM consulta;

-- questão 9 
select c.data_consulta, c.hora_consulta, c.valor, c.status_consulta, p.nome as nome_paciente, m.nome as nome_medico, e.nome as especialidade
from consulta c
inner join paciente p on c.paciente_id = p.paciente_id
inner join medico m on c.medico_id = m.medico_id
inner join especialidade e on m.especialidade_id = e.especialidade_id;

use lojasemsujeira;

select min(valor) as menor_preco, nome
from produto
group by nome asc
limit 1; 

select nome, produto_id, valor
from produto
where valor= (select max(valor) as maior_preco from produto )
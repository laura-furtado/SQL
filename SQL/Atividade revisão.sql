create database academia;
use academia;

create table modalidade(
modalidade_id int auto_increment,
nome varchar(20) not null,
descricao varchar(30) not null,
primary key(modalidade_id)
);

create table instrutor(
instrutor_id int auto_increment,
nome varchar(20) not null,
cref varchar(20) not null,
telefone varchar(20) not null,
modalidade_id int not null,
primary key(instrutor_id),
foreign key(modalidade_id) references modalidade(modalidade_id)
);

create table aluno(
aluno_id int auto_increment,
cpf varchar(20) not null,
email varchar(20) not null,
telefone varchar(20) not null,
data_nascimento date not null,
primary key(aluno_id));

create table aula(
aula_id int auto_increment,
dia_semana varchar(10) not null,
horario_inicio time not null,
duracao_min int not null,
capacidade int not null,
instrutor_id int not null,
modalidade_id int not null,
primary key(aula_id),
foreign key (instrutor_id) references instrutor(instrutor_id),
foreign key(modalidade_id) references modalidade(modalidade_id)
);

create table matricula(
matricula_id int auto_increment,
data_inscricao date default (current_date),
status_matricula varchar(20),
aluno_id int not null,
aula_id int not null,
primary key(matricula_id),
foreign key (aluno_id) references aluno(aluno_id),
foreign key (aula_id) references aula(aula_id)
);

create table mensalidade(
mensalidade_id int auto_increment,
data_pagamento date not null,
valor_pago decimal(10,2) not null,
mes_referencia int not null,
forma_pagamento varchar(2) not null,
aluno_id int not null,
primary key(mensalidade_id),
foreign key (aluno_id) references aluno(aluno_id)
);

alter table modalidade modify descricao varchar(20);

insert into modalidade(nome, descricao) values
("natação", "neidwui");
insert into modalidade(nome) values
("musculação"),
("spinning");


alter table modalidade
add nivel_dificuldade varchar(20) not null;
describe modalidade;

alter table aluno
add nome varchar(20) not null;

alter table mensalidade
modify forma_pagamento varchar(20) not null;

update matricula
set status_matricula = "suspensa"
where matricula_id=2;

-- questão 5
-- Todos os pagamentos feitos via 'boleto' com valor abaixo de R$ 100,00 foram estornados.
-- Remova esses registros da tabela mensalidade.

select * from mensalidade
where forma_pagamento='boleto' and valor_pago<100;


select nome, email, telefone from aluno
where nome like "%Silva"
order by nome asc;

-- Elabore uma consulta que liste o dia da semana, o horário de início, 
-- a duração, o nome da modalidade e o nome do instrutor de todas as aulas,
-- ordenando por dia da semana e depois por horário.
select au.dia_semana, au.horario_inicio, au.duracao_min, m.nome as modalidade, i.nome as instrutor from aula au
inner join instrutor i on au.instrutor_id = i.instrutor_id
inner join modalidade m on i.modalidade_id = m.modalidade_id
order by au.dia_semana, au.horario_inicio;

-- O financeiro quer saber o total arrecadado por forma de pagamento.
-- Elabore uma consulta que mostre cada forma de pagamento e o total recebido, 
-- exibindo apenas as formas cujo total seja superior a R$ 200,00.
select forma_pagamento, sum(valor_pago) as total_recebido from mensalidade
group by forma_pagamento
having total_recebido>200;

-- A diretoria quer identificar quais alunos ainda não realizaram nenhum pagamento de mensalidade. 
-- Liste o nome e o e-mail desses alunos.
SELECT a.nome, a.email
FROM aluno a
    LEFT JOIN mensalidade m ON m.aluno_id = a.aluno_id
WHERE m.mensalidade_id IS NULL;


-- A diretoria quer identificar quais alunos ainda não realizaram nenhum pagamento de mensalidade. 
-- Liste o nome e o e-mail desses alunos.
select a.nome, a.email from aluno a
left join mensalidade m on m.aluno_id = a.aluno_id
where m.mensalidade_id is null;


-- 10.  O setor operacional quer saber quantas matrículas ATIVAS cada aula possui. 
-- Elabore uma consulta que liste o nome da modalidade, o dia da semana, o horário e 
-- quantidade de matrículas ativas, exibindo apenas as aulas com pelo menos 1 matrícula ativa.
select mo.nome as modalidade, au.dia_semana, au.horario_inicio, count(*) as aulas_ativas from matricula ma
inner join aula au on ma.aula_id = au.aula_id
inner join modalidade mo on au.modalidade_id = mo.modalidade_id
where status_matricula = "Ativa"
group by ma.aula_id;

-- A gestão quer identificar alunos que pagaram mensalidade com valor acima da média geral de todos os pagamentos registrados.
--  Liste o nome do aluno, o valor pago e a data do pagamento, do maior valor para o menor.
select al.nome, m.valor_pago, m.data_pagamento from mensalidade m
inner join aluno al on m.aluno_id = al.aluno_id
where valor_pago>=(select avg(valor_pago) from mensalidade)
order by valor_pago desc;

-- Crie uma VIEW chamada vw_agenda_completa que reúna: nome do aluno,
-- nome da modalidade, nome do instrutor, dia da semana, horário de início e status da matrícula. 
-- Essa view deve facilitar a consulta diária da recepção sobre quem está matriculado em qual aula.
create view vw_agenda_completa as 
select al.nome as nome_aluno, mo.nome as modalidade, i.nome as nome_instrutor, au.dia_semana, au.horario_inicio, ma.status_matricula from matricula ma
inner join aluno al on ma.aluno_id = al.aluno_id
inner join aula au on ma.aula_id = au.aula_id
inner join instrutor i on au.instrutor_id = i.instrutor_id
inner join modalidade mo on au.modalidade_id = mo.modalidade_id;

update matricula
set status_matricula = "SUSPENSA" 
where matricula_id = 2;

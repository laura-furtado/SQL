Create database if not exists hotel;
use hotel;

create table hospede(
id_hospede int auto_increment,
nome varchar(100) not null,
cpf varchar(11) not null,
sexo varchar(15) not null,
dataDeNascimento date not null,
primary key (id_hospede)
);

create table telefone(
id_telefone int auto_increment,
telefone varchar(14) not null,
id_hospede int not null,
foreign key (id_hospede) references hospede (id_hospede),
primary key (id_telefone)
);

create table hospedeResponsavel(
id_hospedeResponsavel int auto_increment,
nome varchar(100) not null,
cpf varchar(11) not null,
sexo varchar(15) not null,
email varchar(100) not null,
dataDeNascimento date not null,
primary key (id_hospedeResponsavel)
);

create table quartos(
id_quarto int auto_increment,
numeroDoQuarto int not null,
tipoDoChale varchar(20) not null,
capacidade int not null,
precoDiaria float not null,
possuiJacuzzi tinyint(1) not null,
possuiVista tinyint(1) not null,
descricao varchar(500),
primary key (id_quarto)
);

create table reserva(
id_reserva int auto_increment,
dataEntrada date default (current_date()),
dataSaida date default (current_date()),
numHospedes int not null,
statusReserva varchar(10) not null,
id_hospedeResponsavel int not null,
foreign key (id_hospedeResponsavel) references hospedeResponsavel(id_hospedeResponsavel),
id_quarto int not null,
foreign key (id_quarto) references quartos(id_quarto)
);

create 






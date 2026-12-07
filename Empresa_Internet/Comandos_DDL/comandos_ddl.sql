create table Cliente(
    ID_Cliente int generated always as identity primary key,
    Nome varchar(255) not null,
    Cpf varchar(255)  not null unique,
    Telefone varchar(255) null,
    Email varchar(255) not null unique
);

create table Plano(
    Id_Plano int generated always as identity primary key,
    Valor float not null,
    Nome varchar(255) not null,
    Velocidade varchar(255) not null,
    Descricao varchar(255) not null
);

create table Maquinas(
    ID_Maquina int generated always as identity primary key,
    Tipo varchar(255) not null,
    Estado varchar(255) not null,
    Nome varchar(255) not null
);

create table Departamento(
    ID_Departamento int generated always as identity primary key,
    Nome varchar(255) not null,
    Descricao varchar(255) not null,
    ID_Maquina int null,
    foreign key(ID_Maquina) references Maquinas(ID_Maquina)
);

create table Empregado(
    ID_Empregado int generated always as identity primary key,
    Nome varchar(255) not null,
    Cargo varchar(255)not null,
    Cpf varchar(255) not null unique,
    Email varchar(255) not null unique,
    ID_Departamento int not null,
    foreign key(ID_Departamento) references Departamento(ID_Departamento)
);

create table Supervisao(
    ID_Empregado int not null,
    ID_Supervirsor int not null,
    foreign key(ID_Empregado) references Empregado(ID_Empregado),
    foreign key(ID_Supervirsor) references Empregado(ID_Empregado)
);

create table Contrato(
    ID_Contrato int generated always as identity primary key,
    Inicio_dt timestamp not null,
    Fim_dt timestamp not null,
    Situacao boolean not null default(false),
    ID_Cliente int not null,
    ID_Plano int not null,
    ID_Empregado int not null,
    foreign key(ID_Cliente) references Cliente(ID_Cliente),
    foreign key(ID_Plano) references Plano(Id_Plano),
    foreign key(ID_Empregado) references Empregado(ID_Empregado)
);

create table Pagamento(
    ID_Contrato int not null primary key,
    Valor float not null,
    forma_pagamento varchar(255) not null,
    Situacao boolean not null default(false),
    dt_pagamento timestamp not null,
    foreign key(ID_Contrato) references Contrato(ID_Contrato)
);
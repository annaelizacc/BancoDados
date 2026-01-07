create database AULA_DANIEL;

use AULA_DANIEL;

create table Clientes (
Cliente int,
Nome varchar (255)
);

alter table Clientes 
add Email varchar (60);

select * from Clientes;

#deletado a tabela
alter table Clientes 
drop column Email;

#modificando o varchar da tabela (nome)
alter table Clientes 
modify column nome varchar (150);

#mostra todas as tabela do meu banco 
show tables;

# ver a estrutura da nossa tabela
desc Clientes;


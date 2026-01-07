create database BD;

use BD;

drop database BD;

create table Pessoas (
PessoasId int, 
sobrenome  varchar (255),
Nome varchar (255),
Endereco varchar (255),
Cidade varchar (255)
);

insert into PESSOAS (PessoasId, Nome, Sobrenome, Endereco, Cidade)
values (1, "Anna", "Eliza", "Rua Africa", "Santa Luzia");

select * from PESSOAS;

create table TB_PessoasResumida
As select PessoasId, Nome 
from PESSOAS ;

insert into TB_PessoasResumida(PessoasId, Nome)
values(1, "Anna");

select * from TB_PessoasResumida;

drop table TB_PessoasResumida; 

truncate table PESSOAS;

select * from PESSOAS;

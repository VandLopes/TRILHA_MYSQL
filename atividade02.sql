create database atividade02;
USE atividade02;
create table produtos (id int primary key ,nome varchar(12),preco decimal(10,2),quantidade_estoque int,data_cadastro date);
alter table produtos
add descricao varchar(44);
alter table produtos
modify preco decimal(8,2);
alter table produtos
drop column quantidade_estoque;
drop table produtos



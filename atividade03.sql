use atividade02;
create table funcionarios (id_funcionario int primary key, nome varchar(44), email varchar(44), cargo varchar(44));
insert into funcionarios values (1, "Vand" ,"vanderlei@teste", "gerente");
insert into funcionarios values
(2,"John","john@teste","funcionario"),
(3,"Ragnar","ragnar@teste","funcionario"),
(4,"Ray","ray@teste","funcionario"),
(5,"Criston","criston@teste","funcionario"),
(6,"Jorge","jorge@teste","funcionario");
alter table funcionarios add cidade varchar(15) default "Não informado";
insert into funcionarios values (7,"Clay","clay@teste","funcionario");

select * from funcionarios where cargo = "funcionario";

select * from funcionarios where cargo = "funcionario" order by nome;

select * from funcionarios where cargo = "funcionario" order by nome limit 3;

select distinct cidade from funcionarios;

select cargo, count(*) from funcionarios group by cargo;

update funcionarios set cargo = "coordenador" where cargo = "funcionario" and nome = "Ray";

delete from funcionarios where cargo = "funcionario";



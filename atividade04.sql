use atividade02;
create table clientes (id_cliente int primary key not null, nome_cliente varchar(12));
create table pedido (id_pedido int primary key not null, id_cliente int , foreign key (id_cliente) references clientes(id_cliente));
SHOW CREATE TABLE pedido;
ALTER TABLE pedido
DROP FOREIGN KEY pedido_ibfk_1;
alter table pedido
add foreign key (id_cliente) 
references clientes(id_cliente)
on delete cascade;
insert into clientes values (01,"vand"),(02,"pedro"),(03,"cleber"),(04,"renat"),(05,"john"),(06,"tristan"),(07,"chris"),(08,"becker"),(09,"harry"),(10,"rooney");
insert into pedido (id_pedido, id_cliente) values(1, 01),(2, 02),(3, 03),(4, 04),(5, 05),(6, 06),(7, 07),(8, 08),(9, 09),(10, 10);
select * from pedido where id_cliente = 01;

create table produtos (id_produto INT auto_increment primary key, nome varchar(100),preco decimal(10,2));
create table pedido_produto (id_pedido int, id_produto int, quantidade int, primary key (id_pedido, id_produto), foreign key (id_pedido) references pedido(id_pedido) on delete cascade on update cascade, foreign key (id_produto) references produtos(id_produto) on delete cascade on update cascade);

insert into produtos values (1,"banana",2);
insert into produtos values (2,"maça",3);
insert into produtos values (3,"abacate",4);
insert into produtos values (4,"carambola",3);

insert into pedido_produto values (1,1,5);
insert into pedido_produto values (1,3,2);
insert into pedido_produto values (1,2,3);

select * from pedido;
select * from pedido_produto;

select pedido.id_pedido, produtos.nome, pedido_produto.quantidade
from pedido_produto
join pedido on pedido_produto.id_pedido = pedido.id_pedido
join produtos on pedido_produto.id_produto = produtos.id_produto
where pedido.id_pedido = 1;

select 
    clientes.nome_cliente,
    produtos.nome as produto,
    pedido_produto.quantidade
from pedido_produto
join pedido 
    on pedido_produto.id_pedido = pedido.id_pedido
join clientes 
    on pedido.id_cliente = clientes.id_cliente
join produtos 
    on pedido_produto.id_produto = produtos.id_produto;
    
ALTER TABLE pedido
ADD CONSTRAINT fk_pedido_cliente
FOREIGN KEY (id_cliente)
REFERENCES clientes(id_cliente)
ON DELETE CASCADE; 

ALTER TABLE pedido
DROP FOREIGN KEY fk_pedido_cliente;

ALTER TABLE pedido
ADD CONSTRAINT fk_pedido_cliente
FOREIGN KEY (id_cliente)
REFERENCES clientes(id_cliente)
ON DELETE CASCADE
ON UPDATE CASCADE;

select distinct pedido.id_pedido
from pedido_produto
join pedido 
    on pedido_produto.id_pedido = pedido.id_pedido
join produtos 
    on pedido_produto.id_produto = produtos.id_produto
where produtos.nome = 'banana';






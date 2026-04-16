use atividade02;

CREATE INDEX idx_nome_cliente
ON clientes(nome_cliente);

alter table clientes
ADD COLUMN email VARCHAR(100);

CREATE UNIQUE INDEX idx_email_cliente
ON clientes(email);

alter table clientes
ADD COLUMN cidade VARCHAR(100);

CREATE INDEX idx_nome_cidade
ON clientes(nome_cliente, cidade);

EXPLAIN
SELECT c.nome_cliente, p.valor_total
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente;

CREATE INDEX idx_pedidos_cliente
ON pedidos(id_cliente);

CREATE INDEX idx_nome
ON clientes(nome_cliente);

SELECT *
FROM clientes
ORDER BY nome_cliente
LIMIT 5;

SELECT * FROM clientes
WHERE nome_cliente = 'vand';

alter table produtos
ADD COLUMN categoria VARCHAR(100);

CREATE INDEX idx_categoria
ON produtos(categoria);

CREATE INDEX idx_preco
ON produtos(preco);

EXPLAIN
SELECT c.nome_cliente, SUM(p.valor_total)
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.nome_cliente;
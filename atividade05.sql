use atividade02;

ALTER TABLE pedidos
ADD COLUMN valor_total DECIMAL(10,2);

SELECT c.nome_cliente, p.valor_total
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT c.nome_cliente, p.valor_total
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT c.nome_cliente, p.valor_total
FROM clientes c
RIGHT JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT c.nome_cliente, p.valor_total
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente

UNION

SELECT c.nome_cliente, p.valor_total
FROM clientes c
RIGHT JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT nome_cliente
FROM clientes
WHERE id_cliente = (
    SELECT id_cliente
    FROM pedidos
    ORDER BY valor_total DESC
    LIMIT 1
);

INSERT INTO pedidos (id_pedido, id_cliente, valor_total)
VALUES (
    999,
    (
        SELECT id_cliente FROM (
            SELECT id_cliente
            FROM pedidos
            ORDER BY valor_total DESC
            LIMIT 1
        ) AS temp
    ),
    300
);

SELECT COUNT(*) AS total_pedidos
FROM pedidos;

SELECT c.nome_cliente, SUM(p.valor_total) AS total_vendas
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.nome_cliente;

SELECT c.nome_cliente, SUM(p.valor_total) AS total_vendas
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
GROUP BY c.nome_cliente
HAVING SUM(p.valor_total) > 200;

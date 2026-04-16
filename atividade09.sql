use atividade02;

SELECT CONCAT(nome_cliente, '_', id_cliente) AS identificador
FROM clientes;

SELECT SUBSTRING(nome, 1, 3) AS inicio_nome
FROM produtos;

SELECT UPPER(nome_cliente) AS nome_maiusculo
FROM clientes;

SELECT DATE_FORMAT(NOW(), '%d/%m/%Y %H:%i:%s') AS data_formatada;

ALTER TABLE pedidos ADD COLUMN data_pedido date;

SELECT id_pedido,
       DATEDIFF(NOW(), data_pedido) AS dias_passados
FROM pedidos;

SELECT nome,
       ROUND(preco, 2) AS preco_arredondado
FROM produtos;

CREATE TABLE vendas (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    total_vendas DECIMAL(10,2) NOT NULL
);

SELECT total_vendas,
       FLOOR(total_vendas) AS arredondado_para_baixo,
       CEIL(total_vendas) AS arredondado_para_cima
FROM vendas;

DROP PROCEDURE inserir_pedido;


ALTER TABLE pedido_produto
DROP FOREIGN KEY pedido_produto_ibfk_1;

SHOW CREATE TABLE pedidos;

ALTER TABLE pedidos
MODIFY id_pedido INT NOT NULL AUTO_INCREMENT;

DELIMITER $$

CREATE PROCEDURE inserir_pedido (
    IN p_id_cliente INT,
    IN p_data DATE,
    IN p_valor DECIMAL(10,2)
)
BEGIN
    INSERT INTO pedidos (id_cliente, data_pedido, valor_total)
    VALUES (p_id_cliente, p_data, p_valor);
END $$

DELIMITER ;

CALL inserir_pedido(1, '2026-04-15', 150.00);

DELIMITER $$

CREATE FUNCTION calcular_total_com_desconto (
    valor DECIMAL(10,2),
    desconto DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN valor - (valor * desconto / 100);
END $$

DELIMITER ;

SELECT id_pedido,
       calcular_total_com_desconto(valor_total, 10) AS total_com_desconto
FROM pedidos;


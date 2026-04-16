-- Criação do Banco de Dados
CREATE DATABASE IF NOT EXISTS sistema_vendas;
USE sistema_vendas;

-- Tabela clientes [cite: 38]
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY, -- [cite: 40]
    nome VARCHAR(100) NOT NULL, -- [cite: 40]
    email VARCHAR(100), -- [cite: 40]
    telefone VARCHAR(20) -- [cite: 40]
);

-- Tabela produtos [cite: 42]
CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY, -- [cite: 44]
    nome VARCHAR(100) NOT NULL, -- [cite: 44]
    preco DECIMAL(10,2) NOT NULL, -- [cite: 44]
    estoque INT NOT NULL -- [cite: 44]
);

-- Tabela pedidos [cite: 46]
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY, -- [cite: 51]
    id_cliente INT, -- [cite: 51]
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP, -- [cite: 51]
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) 
        ON DELETE CASCADE ON UPDATE CASCADE -- [cite: 67, 68]
);

-- Tabela pedido_produto (Relacionamento N:N) [cite: 52, 56]
CREATE TABLE pedido_produto (
    id_pedido INT, -- [cite: 55]
    id_produto INT, -- [cite: 55]
    quantidade INT NOT NULL, -- [cite: 55]
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido) 
        ON DELETE CASCADE ON UPDATE CASCADE, -- [cite: 67, 68]
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto) 
        ON DELETE CASCADE ON UPDATE CASCADE -- [cite: 67, 68]
);

___________


SELECT 
    p.id_pedido, 
    c.nome AS cliente, 
    pr.nome AS produto, 
    pp.quantidade -- [cite: 73, 74, 76, 80]
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
JOIN pedido_produto pp ON p.id_pedido = pp.id_pedido
JOIN produtos pr ON pp.id_produto = pr.id_produto; -- [cite: 85, 86, 87, 88]

SELECT nome 
FROM produtos 
WHERE id_produto = (
    SELECT id_produto 
    FROM pedido_produto 
    GROUP BY id_produto 
    ORDER BY SUM(quantidade) DESC 
    LIMIT 1
); -- [cite: 90, 91, 92, 94, 95, 96, 97, 98]

___________________________

DELIMITER //

CREATE PROCEDURE registrar_pedido(
    IN p_id_cliente INT, 
    IN p_id_produto INT, 
    IN p_quantidade INT
)
BEGIN
    DECLARE v_estoque_atual INT;

    -- Início da transação garantindo a segurança dos dados [cite: 112]
    START TRANSACTION;

    -- Verificar o estoque atual do produto [cite: 114]
    SELECT estoque INTO v_estoque_atual 
    FROM produtos 
    WHERE id_produto = p_id_produto FOR UPDATE;

    -- Bônus: Controle para evitar estoque negativo [cite: 115]
    IF v_estoque_atual >= p_quantidade THEN
        
        -- Cria o pedido [cite: 102]
        INSERT INTO pedidos (id_cliente, data_pedido) VALUES (p_id_cliente, NOW());
        
        -- Captura o ID do pedido gerado
        SET @novo_id_pedido = LAST_INSERT_ID();

        -- Associa o produto ao pedido
        INSERT INTO pedido_produto (id_pedido, id_produto, quantidade) 
        VALUES (@novo_id_pedido, p_id_produto, p_quantidade);

        -- Atualiza o estoque descontando a quantidade [cite: 102]
        UPDATE produtos 
        SET estoque = estoque - p_quantidade 
        WHERE id_produto = p_id_produto;

        -- Confirma a operação
        COMMIT;
    ELSE
        -- Desfaz a operação se não houver estoque e retorna erro 
        ROLLBACK;
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Erro: Estoque insuficiente para realizar a venda.';
    END IF;

END //

DELIMITER ;

__________________________

-- Criação de Índices em colunas estratégicas [cite: 118, 122]
CREATE INDEX idx_cliente ON pedidos (id_cliente); -- [cite: 123]
CREATE INDEX idx_produto ON pedido_produto (id_produto); -- [cite: 124]

-- Uso do EXPLAIN para análise [cite: 119, 125]
EXPLAIN SELECT * FROM pedidos WHERE id_cliente = 1; -- [cite: 126]
______________________________________________________


-- Cadastrando um cliente (Ele será o id_cliente = 1)
INSERT INTO clientes (nome, email, telefone) 
VALUES ('Emerson Amancio', 'emerson@email.com', '11999999999');

-- Cadastrando produtos
-- Produto 1
INSERT INTO produtos (nome, preco, estoque) 
VALUES ('Notebook Dell', 4500.00, 5);

-- Produto 2 (O que você está tentando vender)
INSERT INTO produtos (nome, preco, estoque) 
VALUES ('Playstation 5', 4200.00, 10);


CALL registrar_pedido(1, 2, 3);

SELECT * FROM produtos;



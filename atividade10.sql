use atividade02 ;

DELIMITER $$

CREATE TRIGGER validar_estoque


BEFORE INSERT ON pedido_produto
FOR EACH ROW
BEGIN
    DECLARE estoque_atual INT;

    SELECT estoque INTO estoque_atual
    FROM produtos
    WHERE id_produto = NEW.id_produto;

    IF NEW.quantidade > estoque_atual THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantidade maior que o estoque disponível';
    END IF;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER atualizar_estoque
AFTER INSERT ON pedido_produto
FOR EACH ROW
BEGIN
    UPDATE produtos
    SET estoque = estoque - NEW.quantidade
    WHERE id_produto = NEW.id_produto;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER log_exclusao_cliente
AFTER DELETE ON clientes
FOR EACH ROW
BEGIN
    INSERT INTO log_acoes (acao, data_hora)
    VALUES (CONCAT('Cliente excluído: ', OLD.id_cliente), NOW());
END $$

DELIMITER ;

DROP TRIGGER log_exclusao_cliente;

CREATE EVENT limpar_logs_antigos
ON SCHEDULE EVERY 1 DAY
STARTS TIMESTAMP(CURRENT_DATE, '23:59:00')
DO
DELETE FROM log_acoes
WHERE data_hora < NOW() - INTERVAL 60 DAY;

CREATE EVENT relatorio_mensal
ON SCHEDULE EVERY 1 MONTH
STARTS TIMESTAMP(CURRENT_DATE, '00:00:00')
DO
INSERT INTO relatorios (data_relatorio, total_vendas)
SELECT NOW(), SUM(total)
FROM pedidos;

SET GLOBAL event_scheduler = ON;

SHOW VARIABLES LIKE 'event_scheduler';

DROP TRIGGER validar_estoque;

DELIMITER $$

CREATE TRIGGER validar_estoque
BEFORE INSERT ON pedido_produto
FOR EACH ROW
BEGIN
    DECLARE estoque_atual INT;

    SELECT estoque INTO estoque_atual
    FROM produtos
    WHERE id_produto = NEW.id_produto;

    IF NEW.quantidade <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantidade inválida';
    END IF;

    IF NEW.quantidade > estoque_atual THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Estoque insuficiente';
    END IF;
END $$

DELIMITER ;

SHOW PROFILES;

SET profiling = 1;




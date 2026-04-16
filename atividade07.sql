use atividade02;

CREATE USER 'usuario_local'@'localhost' IDENTIFIED BY 'Senha@123';

CREATE USER 'usuario_remoto'@'%' IDENTIFIED BY 'Senha@123';

ALTER USER 'usuario_local'@'localhost'
IDENTIFIED BY 'Senha$F0rte!2026';

DROP USER 'usuario_remoto'@'%';

GRANT SELECT ON atividade02.clientes
TO 'usuario_local'@'localhost';

REVOKE SELECT ON atividade02.clientes
FROM 'usuario_local'@'localhost';

CREATE USER 'usuario_servidor'@'localhost'
IDENTIFIED BY 'Senha@123';

CREATE TABLE relatorios (
    id_relatorio INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100));
    
DROP USER 'relatorio_user'@'localhost';

CREATE USER 'relatorio_user'@'localhost'
IDENTIFIED BY 'Senha@123';

GRANT SELECT ON atividade02.relatorios
TO 'relatorio_user'@'localhost';

SELECT user, host FROM mysql.user;

SHOW PLUGINS;

SHOW GRANTS FOR 'usuario_local'@'localhost';

CREATE USER 'leitura_user'@'%'
IDENTIFIED BY 'Senha@123';

GRANT SELECT ON producao.*
TO 'leitura_user'@'%';

SET GLOBAL validate_password.policy = STRONG;
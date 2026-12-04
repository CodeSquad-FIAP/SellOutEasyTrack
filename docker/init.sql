-- SellOut EasyTrack — script de inicialização do MySQL no Docker
-- ================================================================
-- Fonte: SellOutEasyTrack_SQL.sql (raiz do repositório, versão 2.0),
-- reescrito para rodar em /docker-entrypoint-initdb.d/init.sql.
--
-- Adaptações em relação ao script versionado (só o necessário para o
-- init do container — o esquema de dados é o mesmo):
-- - sem DROP/CREATE DATABASE e sem USE fixo: o compose já cria o
--   banco via MYSQL_DATABASE (${DB_NAME}) e o entrypoint do MySQL
--   executa este script com esse banco selecionado;
-- - sem CREATE USER / GRANT: o compose já cria o usuário via
--   MYSQL_USER / MYSQL_PASSWORD — o script versionado apagaria esse
--   usuário (DROP USER) e o recriaria com uma senha placeholder;
-- - sem as procedures (DELIMITER): blocos DELIMITER não são seguros
--   no init do container; elas continuam no script versionado para
--   uso manual. A tabela, o seed e as views são idênticos ao versionado.
-- ================================================================

CREATE TABLE IF NOT EXISTS vendas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto VARCHAR(100) NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    valor_unitario DECIMAL(10,2) NOT NULL CHECK (valor_unitario > 0),
    data_venda DATE NOT NULL DEFAULT (CURRENT_DATE),
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    -- Índices para melhor performance
    INDEX idx_produto (produto),
    INDEX idx_data_venda (data_venda),
    INDEX idx_produto_data (produto, data_venda)
) ENGINE=InnoDB
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci
  COMMENT='Tabela de vendas do sistema SellOut EasyTrack';

-- ===============================================
-- DADOS DE EXEMPLO PARA TESTE (idênticos ao script versionado)
-- ===============================================

INSERT INTO vendas (produto, quantidade, valor_unitario, data_venda) VALUES
('Notebook Dell', 2, 2500.00, '2024-01-15'),
('Mouse Logitech', 5, 85.50, '2024-01-16'),
('Teclado Mecânico', 3, 320.00, '2024-01-17'),
('Monitor 24"', 1, 899.99, '2024-01-18'),
('Smartphone Samsung', 4, 1200.00, '2024-01-19'),
('Tablet Apple', 2, 2800.00, '2024-01-20'),
('Fone Bluetooth', 8, 150.00, '2024-01-21'),
('Carregador USB-C', 10, 45.90, '2024-01-22'),
('SSD 1TB', 3, 480.00, '2024-01-23'),
('Webcam HD', 6, 220.00, '2024-01-24');

-- ===============================================
-- VIEWS ÚTEIS PARA RELATÓRIOS (idênticas ao script versionado)
-- ===============================================

-- View para produtos mais vendidos
CREATE OR REPLACE VIEW vw_produtos_mais_vendidos AS
SELECT
    produto,
    SUM(quantidade) as total_quantidade,
    SUM(quantidade * valor_unitario) as total_vendas,
    AVG(valor_unitario) as preco_medio,
    COUNT(*) as numero_vendas
FROM vendas
GROUP BY produto
ORDER BY total_quantidade DESC;

-- View para vendas mensais
CREATE OR REPLACE VIEW vw_vendas_mensais AS
SELECT
    YEAR(data_venda) as ano,
    MONTH(data_venda) as mes,
    MONTHNAME(data_venda) as nome_mes,
    COUNT(*) as total_vendas,
    SUM(quantidade) as total_produtos,
    SUM(quantidade * valor_unitario) as faturamento
FROM vendas
GROUP BY YEAR(data_venda), MONTH(data_venda), MONTHNAME(data_venda)
ORDER BY ano DESC, mes DESC;

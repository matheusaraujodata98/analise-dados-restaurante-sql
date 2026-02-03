USE restaurante;

CREATE OR REPLACE VIEW resumo_pedido AS
SELECT 
    p.id AS pedido_id,
    c.nome AS cliente_nome,
    f.nome AS funcionario_nome,
    pr.nome AS produto_nome,
    pr.preco,
    p.quantidade,
    (p.quantidade * pr.preco) AS total,
    p.data
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
JOIN funcionarios f ON p.funcionario_id = f.id
JOIN produtos pr ON p.produto_id = pr.id;

SELECT 
    pedido_id,
    cliente_nome,
    total
FROM resumo_pedido;

SELECT 
    pedido_id,
    cliente_nome,
    total
FROM resumo_pedido;

EXPLAIN 
SELECT 
    pedido_id,
    cliente_nome,
    total
FROM resumo_pedido;

DELIMITER //
CREATE FUNCTION BuscaIngredientesProduto(produto_id INT)
RETURNS TEXT
DETERMINISTIC
BEGIN
    DECLARE ingredientes TEXT;
    
    SELECT ingredientes
    INTO ingredientes
    FROM info_produtos
    WHERE id_produto = produto_id;

    RETURN ingredientes;
END;
//
DELIMITER ;

SELECT BuscaIngredientesProduto(10) AS ingredientes;

DELIMITER //
CREATE FUNCTION mediaPedido(pedido_id INT)
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    DECLARE media_total DECIMAL(10,2);
    DECLARE total_pedido DECIMAL(10,2);
    DECLARE mensagem VARCHAR(100);

    SELECT AVG(quantidade * pr.preco)
    INTO media_total
    FROM pedidos p
    JOIN produtos pr ON p.produto_id = pr.id;

    SELECT (p.quantidade * pr.preco)
    INTO total_pedido
    FROM pedidos p
    JOIN produtos pr ON p.produto_id = pr.id
    WHERE p.id = pedido_id;

    IF total_pedido > media_total THEN
        SET mensagem = CONCAT('Total do pedido é ACIMA da média (', media_total, ')');
    ELSEIF total_pedido < media_total THEN
        SET mensagem = CONCAT('Total do pedido é ABAIXO da média (', media_total, ')');
    ELSE
        SET mensagem = CONCAT('Total do pedido é IGUAL à média (', media_total, ')');
    END IF;

    RETURN mensagem;
END;
//
DELIMITER ;

SELECT mediaPedido(5) AS resultado_pedido_5;
SELECT mediaPedido(6) AS resultado_pedido_6;

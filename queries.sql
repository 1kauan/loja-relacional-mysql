USE loja_estudo;

-- Catálogo e disponibilidade
SELECT nome, categoria, preco, estoque
FROM produtos
WHERE estoque > 0
ORDER BY categoria, nome;

-- Pedidos com nome do cliente e valor total
SELECT p.id AS pedido, c.nome AS cliente, p.status,
       SUM(i.quantidade * i.preco_unitario) AS total
FROM pedidos AS p
JOIN clientes AS c ON c.id = p.cliente_id
JOIN itens_pedido AS i ON i.pedido_id = p.id
GROUP BY p.id, c.nome, p.status
ORDER BY p.feito_em DESC;

-- Total comprado por cada cliente (inclui clientes sem pedidos)
SELECT c.nome, COALESCE(SUM(i.quantidade * i.preco_unitario), 0) AS total_comprado
FROM clientes AS c
LEFT JOIN pedidos AS p ON p.cliente_id = c.id
LEFT JOIN itens_pedido AS i ON i.pedido_id = p.id
GROUP BY c.id, c.nome
ORDER BY total_comprado DESC;

-- Produtos mais vendidos
SELECT pr.nome, SUM(i.quantidade) AS unidades_vendidas
FROM produtos AS pr
JOIN itens_pedido AS i ON i.produto_id = pr.id
GROUP BY pr.id, pr.nome
ORDER BY unidades_vendidas DESC;

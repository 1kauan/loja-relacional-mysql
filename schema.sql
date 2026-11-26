CREATE DATABASE IF NOT EXISTS loja_estudo
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE loja_estudo;

DROP TABLE IF EXISTS itens_pedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS produtos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE clientes (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE,
  criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE produtos (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  categoria VARCHAR(60) NOT NULL,
  preco DECIMAL(10,2) NOT NULL CHECK (preco >= 0),
  estoque INT UNSIGNED NOT NULL DEFAULT 0
);

CREATE TABLE pedidos (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT UNSIGNED NOT NULL,
  feito_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status ENUM('aberto','pago','enviado','cancelado') NOT NULL DEFAULT 'aberto',
  CONSTRAINT fk_pedidos_clientes FOREIGN KEY (cliente_id)
    REFERENCES clientes(id) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE itens_pedido (
  pedido_id INT UNSIGNED NOT NULL,
  produto_id INT UNSIGNED NOT NULL,
  quantidade SMALLINT UNSIGNED NOT NULL CHECK (quantidade > 0),
  preco_unitario DECIMAL(10,2) NOT NULL CHECK (preco_unitario >= 0),
  PRIMARY KEY (pedido_id, produto_id),
  CONSTRAINT fk_itens_pedido FOREIGN KEY (pedido_id)
    REFERENCES pedidos(id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_itens_produto FOREIGN KEY (produto_id)
    REFERENCES produtos(id) ON UPDATE CASCADE ON DELETE RESTRICT
);

INSERT INTO clientes (nome, email) VALUES
  ('Ana Souza', 'ana@example.test'),
  ('Bruno Lima', 'bruno@example.test'),
  ('Carla Reis', 'carla@example.test');

INSERT INTO produtos (nome, categoria, preco, estoque) VALUES
  ('Teclado compacto', 'Acessórios', 129.90, 14),
  ('Mouse sem fio', 'Acessórios', 89.50, 22),
  ('Suporte para notebook', 'Escritório', 74.00, 8),
  ('Caderno pontilhado', 'Papelaria', 32.90, 35);

INSERT INTO pedidos (cliente_id, feito_em, status) VALUES
  (1, '2026-02-10 10:30:00', 'enviado'),
  (2, '2026-02-12 15:10:00', 'pago'),
  (1, '2026-02-15 09:00:00', 'aberto');

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
  (1, 1, 1, 129.90), (1, 4, 2, 32.90),
  (2, 2, 1, 89.50), (2, 3, 1, 74.00),
  (3, 4, 3, 32.90);

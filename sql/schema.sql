CREATE TABLE categorias (
    id_categoria  INTEGER PRIMARY KEY,
    nome          TEXT NOT NULL UNIQUE
);

CREATE TABLE produtos (
    id_produto    INTEGER PRIMARY KEY,
    nome          TEXT NOT NULL UNIQUE,
    id_categoria  INTEGER NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria)
);

CREATE TABLE clientes (
    id_cliente    INTEGER PRIMARY KEY,
    nome          TEXT NOT NULL UNIQUE,
    cidade        TEXT NOT NULL,
    estado        TEXT NOT NULL CHECK (length(estado) = 2)
);

CREATE TABLE vendedores (
    id_vendedor   INTEGER PRIMARY KEY,
    nome          TEXT NOT NULL UNIQUE
);

CREATE TABLE vendas (
    id_venda         TEXT PRIMARY KEY,
    data_venda       TEXT NOT NULL,
    id_cliente       INTEGER NOT NULL,
    id_produto       INTEGER NOT NULL,
    id_vendedor      INTEGER NOT NULL,
    forma_pagamento  TEXT NOT NULL,
    quantidade       INTEGER NOT NULL CHECK (quantidade > 0),
    preco_unitario   REAL NOT NULL CHECK (preco_unitario > 0),
    custo_unitario   REAL NOT NULL CHECK (custo_unitario > 0),
    CHECK (preco_unitario > custo_unitario),
    FOREIGN KEY (id_cliente)  REFERENCES clientes (id_cliente),
    FOREIGN KEY (id_produto)  REFERENCES produtos (id_produto),
    FOREIGN KEY (id_vendedor) REFERENCES vendedores (id_vendedor)
);

-- Índices para consultas analíticas e junções da fato de vendas.
CREATE INDEX idx_vendas_data_venda ON vendas (data_venda);
CREATE INDEX idx_vendas_cliente ON vendas (id_cliente);
CREATE INDEX idx_vendas_produto ON vendas (id_produto);
CREATE INDEX idx_vendas_vendedor ON vendas (id_vendedor);

CREATE VIEW vw_vendas_detalhadas AS
SELECT v.id_venda,
       v.data_venda,
       strftime('%Y', v.data_venda) AS ano,
       strftime('%m', v.data_venda) AS mes,
       c.nome AS cliente, c.cidade, c.estado,
       p.nome AS produto,
       cat.nome AS categoria,
       vd.nome AS vendedor,
       v.forma_pagamento,
       v.quantidade, v.preco_unitario, v.custo_unitario,
       ROUND(v.quantidade * v.preco_unitario, 2) AS faturamento,
       ROUND(v.quantidade * v.custo_unitario, 2) AS custo_total,
       ROUND(v.quantidade * (v.preco_unitario - v.custo_unitario), 2) AS lucro_bruto
FROM vendas v
JOIN clientes   c   ON c.id_cliente   = v.id_cliente
JOIN produtos   p   ON p.id_produto   = v.id_produto
JOIN categorias cat ON cat.id_categoria = p.id_categoria
JOIN vendedores vd  ON vd.id_vendedor = v.id_vendedor;

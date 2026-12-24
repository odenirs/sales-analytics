-- Consultas de negócio, TechStore Brasil (rodam sobre a view vw_vendas_detalhadas)

-- 1. Números gerais
SELECT COUNT(*) AS vendas, SUM(quantidade) AS unidades,
       ROUND(SUM(faturamento), 2) AS faturamento,
       ROUND(SUM(lucro_bruto), 2) AS lucro_bruto,
       ROUND(100.0 * SUM(lucro_bruto) / SUM(faturamento), 2) AS margem_pct,
       ROUND(SUM(faturamento) / COUNT(*), 2) AS ticket_medio
FROM vw_vendas_detalhadas;

-- 2. Desempenho por categoria
SELECT categoria, COUNT(*) AS vendas, ROUND(SUM(faturamento), 2) AS faturamento,
       ROUND(100.0 * SUM(faturamento) / (SELECT SUM(faturamento) FROM vw_vendas_detalhadas), 1) AS participacao_pct,
       ROUND(SUM(lucro_bruto), 2) AS lucro_bruto,
       ROUND(100.0 * SUM(lucro_bruto) / SUM(faturamento), 2) AS margem_pct
FROM vw_vendas_detalhadas
GROUP BY categoria ORDER BY faturamento DESC;

-- 3. Evolução mensal
SELECT ano, mes, COUNT(*) AS vendas, ROUND(SUM(faturamento), 2) AS faturamento,
       ROUND(SUM(lucro_bruto), 2) AS lucro_bruto,
       ROUND(100.0 * SUM(lucro_bruto) / SUM(faturamento), 2) AS margem_pct
FROM vw_vendas_detalhadas
GROUP BY ano, mes ORDER BY ano, mes;

-- 4. Top 10 produtos por faturamento
SELECT produto, categoria, SUM(quantidade) AS unidades,
       ROUND(SUM(faturamento), 2) AS faturamento,
       ROUND(100.0 * SUM(lucro_bruto) / SUM(faturamento), 2) AS margem_pct
FROM vw_vendas_detalhadas
GROUP BY produto, categoria ORDER BY faturamento DESC LIMIT 10;

-- 5. Faturamento por estado
SELECT estado, COUNT(*) AS vendas, ROUND(SUM(faturamento), 2) AS faturamento,
       ROUND(100.0 * SUM(faturamento) / (SELECT SUM(faturamento) FROM vw_vendas_detalhadas), 1) AS participacao_pct,
       ROUND(100.0 * SUM(lucro_bruto) / SUM(faturamento), 2) AS margem_pct
FROM vw_vendas_detalhadas
GROUP BY estado ORDER BY faturamento DESC;

-- 6. Ranking de vendedores
SELECT vendedor, COUNT(*) AS vendas, ROUND(SUM(faturamento), 2) AS faturamento,
       ROUND(SUM(faturamento) / COUNT(*), 2) AS ticket_medio,
       ROUND(100.0 * SUM(lucro_bruto) / SUM(faturamento), 2) AS margem_pct
FROM vw_vendas_detalhadas
GROUP BY vendedor ORDER BY faturamento DESC;

-- 7. Top 10 clientes
SELECT cliente, cidade, estado, COUNT(*) AS compras,
       ROUND(SUM(faturamento), 2) AS faturamento,
       ROUND(SUM(faturamento) / COUNT(*), 2) AS ticket_medio
FROM vw_vendas_detalhadas
GROUP BY cliente, cidade, estado ORDER BY faturamento DESC LIMIT 10;

-- 8. Forma de pagamento
SELECT forma_pagamento, COUNT(*) AS vendas,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM vw_vendas_detalhadas), 1) AS pct_vendas,
       ROUND(SUM(faturamento), 2) AS faturamento,
       ROUND(SUM(faturamento) / COUNT(*), 2) AS ticket_medio
FROM vw_vendas_detalhadas
GROUP BY forma_pagamento ORDER BY vendas DESC;

-- 9. Crescimento 2025 x 2024 por categoria
SELECT categoria,
       ROUND(SUM(CASE WHEN ano = '2024' THEN faturamento END), 2) AS fat_2024,
       ROUND(SUM(CASE WHEN ano = '2025' THEN faturamento END), 2) AS fat_2025,
       ROUND(100.0 * (SUM(CASE WHEN ano = '2025' THEN faturamento END)
                    / SUM(CASE WHEN ano = '2024' THEN faturamento END) - 1), 1) AS crescimento_pct
FROM vw_vendas_detalhadas
GROUP BY categoria ORDER BY crescimento_pct DESC;

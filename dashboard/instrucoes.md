# Guia do dashboard Power BI

Abra [Dashboard.pbix](Dashboard.pbix) no Power BI Desktop. Os dados importados estão no arquivo; para atualizá-los em outro computador, abra **Transformar dados**, localize a etapa de origem da consulta e selecione a cópia local de `data/processed/vendas_tratadas.csv`. Confira que `Data_Venda` está como data e `Ano_Mes` como texto no formato `AAAA-MM` antes de aplicar e atualizar.

## Páginas

- **Visão executiva:** faturamento, lucro bruto, margem, ticket médio, desempenho por categoria e evolução mensal; filtros de categoria, estado, ano e mês e vendedor.
- **Produtos e regiões:** rankings de dez produtos por faturamento e por unidades vendidas, além de faturamento por estado.
- **Vendas e clientes:** faturamento por vendedor e forma de pagamento, e rankings de clientes por receita e por número de compras.
- **Rentabilidade:** lucro bruto e margem por categoria, total de vendas, unidades, crescimento de 2025 em relação a 2024 e contagem de registros com vendedor ou pagamento não informado.

As segmentações da visão executiva atuam naquela página. Os gráficos de cada página também podem ser selecionados para realçar dados relacionados. Os rankings exibem até dez itens; para análise por outros recortes, observe como as interações entre visuais estão configuradas.

O ticket médio considera o faturamento dividido pela quantidade de vendas. Os valores são referentes à base fictícia tratada; a contagem de não informados pode mudar conforme os filtros aplicados. Há exemplos de medidas em [dax_medidas.md](dax_medidas.md).

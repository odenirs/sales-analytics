# Medidas DAX

Crie estas medidas na tabela `vendas_tratadas`.

```DAX
Faturamento =
SUM(vendas_tratadas[Faturamento])

Lucro Bruto =
SUM(vendas_tratadas[Lucro_Bruto])

Margem Bruta % =
DIVIDE([Lucro Bruto], [Faturamento])

Qtd. Vendas =
DISTINCTCOUNT(vendas_tratadas[ID_Venda])

Unidades Vendidas =
SUM(vendas_tratadas[Quantidade])

Ticket Médio =
DIVIDE([Faturamento], [Qtd. Vendas])

Faturamento Ano Anterior =
CALCULATE(
    [Faturamento],
    SAMEPERIODLASTYEAR(vendas_tratadas[Data_Venda])
)

Crescimento Faturamento % =
DIVIDE(
    [Faturamento] - [Faturamento Ano Anterior],
    [Faturamento Ano Anterior]
)
```

> Para medidas de inteligência de tempo em produção, recomenda-se criar uma tabela calendário contínua e relacioná-la a `Data_Venda`.

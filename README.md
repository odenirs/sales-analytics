# Sales Analytics | TechStore Brasil

Projeto de análise de vendas de uma loja fictícia de tecnologia, da geração e tratamento dos dados à análise com Python, consultas SQL e dashboard em Power BI. O objetivo é identificar padrões de faturamento, rentabilidade e desempenho comercial que apoiem decisões de negócio.

> Projeto de portfólio: empresa, clientes e dados são fictícios. Período: janeiro de 2024 a dezembro de 2025.

## Dashboard

![Visão executiva do dashboard TechStore Brasil](screenshots/visao-executiva.png)

[Produtos e regiões](screenshots/produtos-regioes.png) · [Vendas e clientes](screenshots/vendas-clientes.png) · [Rentabilidade](screenshots/rentabilidade.png)

O relatório possui quatro páginas com indicadores de vendas, rankings de produtos e clientes, desempenho por estado e vendedor e análise de rentabilidade. Na visão executiva, é possível filtrar por categoria, estado, mês e vendedor. O arquivo [Dashboard.pbix](dashboard/Dashboard.pbix) pode ser baixado e aberto no Power BI Desktop; as imagens acima são versões estáticas, sem interatividade no GitHub. Consulte o [guia de uso](dashboard/instrucoes.md).

## Resultados em destaque

- **R$ 8,12 milhões** em faturamento e **R$ 1,53 milhão** em lucro bruto, com margem bruta de **18,87%**.
- O faturamento passou de **R$ 3,77 milhões em 2024** para **R$ 4,34 milhões em 2025**, crescimento aproximado de **15,2%**.
- **Notebooks** lideraram o faturamento, com **R$ 3,92 milhões**; acessórios apresentaram margem bruta de aproximadamente **43,22%**.
- A base tratada reúne **4.990 vendas** e **9.000 unidades**. O relatório identifica 40 registros sem vendedor informado e 30 sem forma de pagamento informada.

Esses resultados descrevem dados simulados, não uma empresa real. As [conclusões executivas](reports/conclusoes.md) apresentam outros achados e sugestões de análise.

## Processo e tecnologias

1. **Geração:** dados fictícios com inconsistências intencionais para exercitar o tratamento.
2. **Preparação:** Python, Pandas e NumPy para padronizar os dados, tratar ausências, identificar duplicidades e separar registros em quarentena. O [log de tratamento](reports/log_tratamento.csv) registra as decisões.
3. **Análise:** Pandas e Matplotlib para exploração, além de SQLite e SQL para estruturar e consultar os dados comerciais.
4. **Visualização:** Power BI para explorar indicadores, rankings e evolução das vendas.

| Pasta | Conteúdo |
| --- | --- |
| [data](data) | Dados originais, tratados e em quarentena. |
| [notebooks](notebooks) | Geração, tratamento, banco SQLite e análise exploratória. |
| [sql](sql) | Esquema relacional e consultas de negócio. |
| [dashboard](dashboard) | Arquivo Power BI e orientações de uso. |
| [reports](reports) | Log de tratamento e conclusões executivas. |
| [screenshots](screenshots) | Imagens das páginas do dashboard. |

## Como executar no Google Colab

Abra os notebooks no Colab e execute as células em sequência:

1. [Geração dos dados](https://colab.research.google.com/github/odenirs/sales-analytics/blob/main/notebooks/01_geracao_dados.ipynb).
2. [Tratamento dos dados](https://colab.research.google.com/github/odenirs/sales-analytics/blob/main/notebooks/02_tratamento_dados.ipynb).
3. [Banco SQLite](https://colab.research.google.com/github/odenirs/sales-analytics/blob/main/notebooks/02b_banco_sqlite.ipynb).
4. [Análise exploratória](https://colab.research.google.com/github/odenirs/sales-analytics/blob/main/notebooks/03_analise_exploratoria.ipynb).

Os notebooks de tratamento, banco e análise leem os CSVs publicados no GitHub. Eles geram arquivos no ambiente do Colab e algumas células iniciam downloads. O notebook do banco recria `techstore.db` a cada execução; salve uma cópia antes de executá-lo caso precise preservar um banco anterior. As consultas estão em [consultas.sql](sql/consultas.sql).

Para atualizar os dados do dashboard, talvez seja necessário apontar a fonte para `data/processed/vendas_tratadas.csv` na sua cópia local, conforme o [guia do dashboard](dashboard/instrucoes.md).

## Licença

Distribuído sob a [licença MIT](LICENSE).

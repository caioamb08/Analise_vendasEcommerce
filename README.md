# Vendas, metas e prejuízo em um e-commerce

Projeto com SQL e Python usando três bases do Kaggle: pedidos, itens e metas de vendas (abril/2018 a março/2019).

## Perguntas
- A empresa bateu as metas?
- Onde ela perdeu dinheiro?
- Dá para prever se um item vai dar prejuízo?

## Etapas
1. **MySQL:** limpeza, conversão de datas, JOIN e views.
2. **Python:** análise e gráficos com pandas e matplotlib.
3. **Modelo:** classificação com scikit-learn.

## Principais resultados
- Vendas de cerca de 431 mil contra meta de 436 mil; a meta foi batida em 5 dos 12 meses.
- Prejuízo em todos os meses de abril a setembro e lucro de outubro a março.
- Tables e Electronic Games foram as únicas subcategorias com prejuízo.
- O modelo acertou 80% no teste, mas uma regra usando só o mês acerta 79%.

## Limitações
Há apenas um ano de dados e a base não traz desconto nem custo dos produtos.

## Arquivos
- `Analise_vendas.sql`: comandos do MySQL
- `Resultado_vendas.ipynb`: análise e modelo
- `base_vendas.csv` e `vendas_x_meta.csv`: dados usados no notebook

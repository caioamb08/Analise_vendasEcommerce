# Análise de Vendas, Metas e Rentabilidade em um E-commerce

Projeto de análise de dados desenvolvido para avaliar o desempenho comercial de um e-commerce, investigar períodos e produtos associados a prejuízos e explorar o uso de Machine Learning na identificação de itens com resultado financeiro negativo.

O projeto integra três bases de dados — pedidos, itens vendidos e metas comerciais — utilizando **MySQL** para preparação e integração dos dados e **Python** para análise exploratória, visualização e modelagem preditiva.

## Visão geral

| Etapa | O que foi desenvolvido |
|---|---|
| Integração de dados | Relacionamento de três bases por meio de SQL e chaves em comum |
| Preparação | Tratamento de dados, conversão de tipos e criação de consultas e views |
| Análise exploratória | Avaliação de vendas, metas, lucro e desempenho por período e produto |
| Machine Learning | Comparação de modelos de classificação para identificar itens com prejuízo |

**Período analisado:** abril de 2018 a março de 2019.

## Problema de negócio

A análise foi orientada por quatro perguntas:

1. O e-commerce atingiu suas metas de vendas ao longo dos meses?
2. Em quais períodos a operação apresentou prejuízo?
3. Quais categorias e subcategorias concentraram resultados negativos?
4. É possível identificar, com base nas características dos itens vendidos, aqueles com maior probabilidade de apresentar prejuízo?

A proposta foi transformar diferentes fontes de dados comerciais em informações que ajudem a compreender o desempenho do negócio e direcionar investigações sobre sua rentabilidade.

## Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| MySQL | Limpeza, transformação, integração e consultas SQL |
| Python | Análise e manipulação dos dados |
| Pandas | Preparação e exploração das bases |
| Matplotlib | Visualização dos resultados |
| Scikit-learn | Pré-processamento, treinamento e avaliação dos modelos |
| Jupyter Notebook | Desenvolvimento e documentação das análises |

## Dados e integração

Foram utilizadas três bases disponibilizadas no Kaggle:

- **List of Orders:** informações sobre pedidos, clientes e localização.
- **Order Details:** informações sobre produtos, categorias, quantidades, valores e lucro.
- **Sales Target:** metas comerciais por período.

As bases foram importadas para o MySQL e preparadas para formar uma visão integrada das operações. Entre as atividades realizadas estão:

- Verificação e tratamento dos dados.
- Conversão de tipos, incluindo campos de data.
- Relacionamento das tabelas por identificadores em comum.
- Integração com consultas SQL e operações `JOIN`.
- Agregações para analisar vendas, metas e resultados financeiros.
- Criação de views para organizar os dados utilizados nas análises.

Após essa etapa, os dados integrados foram utilizados nas análises desenvolvidas em Python.

## Análise exploratória

### 1. Vendas em relação às metas

O volume total de vendas no período foi de aproximadamente **431 mil**, enquanto a soma das metas comerciais foi de aproximadamente **436 mil**.

A comparação mensal permitiu observar a evolução do desempenho comercial em relação aos objetivos estabelecidos, em vez de considerar apenas o resultado acumulado.

### 2. Evolução mensal do lucro

A análise identificou uma mudança no comportamento dos resultados ao longo do período:

- **Abril a setembro:** meses com resultados negativos.
- **Outubro a março:** meses com resultados positivos.

Essa diferença entre os períodos indica um padrão que merece investigação. A identificação desse comportamento ajuda a direcionar análises sobre fatores comerciais e operacionais que podem estar relacionados à rentabilidade.

### 3. Rentabilidade por categoria e subcategoria

A análise por categoria mostrou diferenças nos resultados financeiros:

| Categoria | Vendas aproximadas | Lucro aproximado |
|---|---:|---:|
| Clothing | 139.054 | 11.163 |
| Electronics | 165.267 | 10.494 |
| Furniture | 127.181 | 2.298 |

Na análise por subcategoria, dois grupos apresentaram prejuízo:

| Subcategoria | Resultado aproximado |
|---|---:|
| Tables | -4.011 |
| Electronic Games | -1.236 |

Esses resultados mostram que volume de vendas e rentabilidade não devem ser analisados isoladamente. As subcategorias identificadas podem ser priorizadas em investigações sobre preços, custos e condições comerciais.

## Machine Learning: identificação de itens com prejuízo

Além da análise exploratória, foi desenvolvido um modelo de classificação para investigar se as características dos itens vendidos ajudam a identificar registros com resultado financeiro negativo.

### Definição do problema

A variável-alvo foi construída a partir do lucro:

- `0`: item sem prejuízo.
- `1`: item com prejuízo.

Foram utilizadas as seguintes variáveis preditoras:

- Categoria e subcategoria.
- Estado.
- Quantidade.
- Valor do item.
- Mês da venda.

### Preparação e treinamento

O fluxo de modelagem incluiu:

- Separação entre variáveis preditoras e variável-alvo.
- Pré-processamento de variáveis categóricas e numéricas.
- Aplicação de `OneHotEncoder` e `StandardScaler`.
- Organização do pré-processamento e dos estimadores em pipelines do Scikit-learn.
- Comparação entre Dummy Classifier, Regressão Logística e Random Forest.
- Avaliação dos modelos por validação cruzada.
- Avaliação final em conjunto de teste separado.
- Análise da importância das variáveis.

### Desempenho do modelo

O **Random Forest** apresentou o melhor resultado entre os modelos avaliados.

| Métrica | Resultado no conjunto de teste |
|---|---:|
| Acurácia | 80,22% |
| Precisão — classe de prejuízo | 68% |
| Recall — classe de prejuízo | 77% |
| F1-score — classe de prejuízo | 72% |

O recall de **77%** indica que o modelo identificou aproximadamente 77% dos itens que realmente pertenciam à classe de prejuízo no conjunto de teste. A precisão de **68%** indica que, entre os itens classificados pelo modelo como prejuízo, 68% eram efetivamente dessa classe.

Para comparação, uma regra simples (considerar prejuízo em toda venda de abril a setembro) acerta **79,11%** no mesmo teste, contra **80,22%** do Random Forest. Ou seja, o modelo acrescenta pouco além do mês da venda.

A análise de importância das variáveis apontou o **mês da venda** como o fator mais importante, com grande distância para os demais. Esse resultado reforça a necessidade de interpretar o modelo considerando o período limitado da base e a possibilidade de mudanças no comportamento das vendas.

### Interpretação dos resultados

As métricas mostram que o modelo conseguiu identificar padrões associados aos registros com prejuízo dentro da amostra analisada. Isso demonstra o potencial da classificação como ferramenta de apoio à investigação, mas não significa que o modelo esteja pronto para uso operacional ou que mantenha o mesmo desempenho em períodos diferentes.

## Conclusões e oportunidades de negócio

A integração das bases permitiu analisar o desempenho comercial sob diferentes perspectivas: metas, evolução mensal, categorias e subcategorias.

Os principais pontos identificados foram:

- O total de vendas ficou próximo, mas abaixo, do total acumulado das metas.
- O comportamento mensal do lucro mudou entre os dois semestres analisados.
- As subcategorias Tables e Electronic Games apresentaram resultados negativos.
- O Random Forest identificou aproximadamente 77% dos registros com prejuízo no conjunto de teste.
- O mês da venda foi a informação mais importante para o modelo, que superou por pouco uma regra baseada apenas nele (80,22% contra 79,11%).

Do ponto de vista do negócio, os resultados podem orientar investigações mais detalhadas sobre a rentabilidade de produtos, a evolução dos resultados ao longo do ano e os fatores associados à ocorrência de prejuízos.

## Limitações e próximos passos

Os resultados devem ser interpretados considerando as seguintes limitações:

- **Período:** a base contempla abril de 2018 a março de 2019, aproximadamente um ano de operações. Portanto, não permite avaliar padrões de longo prazo.
- **Informações financeiras:** não há detalhamento completo de custos individuais e descontos, o que limita investigações mais profundas sobre a formação do lucro.
- **Validação do modelo:** a avaliação final utilizou uma divisão aleatória dos dados. Como o mês da venda apresentou relevância, uma validação temporal seria importante para avaliar o desempenho em períodos posteriores aos utilizados no treinamento.
- **Generalização:** as métricas obtidas representam o desempenho na amostra disponível e não garantem resultados equivalentes em outros períodos ou operações.

Como evolução, o projeto poderia incorporar dados de períodos adicionais, informações mais detalhadas de custos e descontos e uma avaliação temporal do modelo.

## Estrutura do repositório

```text
Analise_vendasEcommerce/
│
├── Dados_originais/
│
├── Analise_vendas.sql
│
├── Resultado_vendas.ipynb
│
├── base_vendas.csv
│
├── vendas_x_meta.csv
│
└── README.md
```

## Como explorar o projeto

- **Consultas e integração:** consulte o arquivo `Analise_vendas.sql` para acompanhar as etapas realizadas no MySQL.
- **Análises e modelagem:** abra `Resultado_vendas.ipynb` para visualizar a exploração dos dados, os gráficos e o desenvolvimento dos modelos.
- **Bases utilizadas:** a pasta `Dados_originais/` reúne os arquivos de origem; os arquivos CSV na raiz contêm dados preparados para as análises.

## Fonte dos dados

As bases utilizadas foram disponibilizadas no Kaggle:

- List of Orders
- Order Details
- Sales Target

## Considerações finais

Este projeto foi desenvolvido com foco em um problema empresarial: compreender o desempenho de vendas e investigar a ocorrência de prejuízos em um e-commerce.

A solução combina integração de dados com SQL, análise exploratória em Python e aplicação de Machine Learning. O foco não foi apenas treinar um modelo, mas utilizar os dados para responder perguntas de negócio, identificar pontos de atenção e produzir informações que possam apoiar a tomada de decisão.

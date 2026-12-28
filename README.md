# Análise de Vendas, Metas e Prejuízos em um E-commerce

Projeto de análise de dados desenvolvido para investigar o desempenho comercial de um e-commerce, identificar padrões relacionados à ocorrência de prejuízos e avaliar a possibilidade de antecipar resultados negativos por meio de Machine Learning.

O trabalho integra três bases de dados distintas, utilizando **MySQL** para limpeza, transformação e relacionamento das informações e **Python** para análise exploratória, visualização e construção de modelos preditivos.

## Objetivos do projeto

O objetivo foi transformar dados comerciais em informações que pudessem auxiliar a empresa na compreensão de seu desempenho e na identificação de oportunidades de melhoria.

A análise foi orientada pelas seguintes perguntas de negócio:

1. O e-commerce conseguiu atingir suas metas mensais de vendas?
2. Quais períodos apresentaram prejuízo?
3. Quais categorias e subcategorias concentraram resultados negativos?
4. É possível identificar itens com maior probabilidade de gerar prejuízo utilizando Machine Learning?

## Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| MySQL | Limpeza, transformação, integração e consultas SQL |
| Python | Análise e manipulação dos dados |
| Pandas | Tratamento e exploração das bases |
| Matplotlib | Visualização dos resultados |
| Scikit-learn | Construção e avaliação dos modelos de Machine Learning |
| Jupyter Notebook | Desenvolvimento e documentação das análises |

## Bases de dados e integração

Foram utilizadas três bases de dados disponibilizadas no Kaggle:

- **List of Orders:** informações sobre pedidos, clientes e localização.
- **Order Details:** informações sobre os itens vendidos, quantidades, valores e lucros.
- **Sales Target:** metas comerciais estabelecidas para os períodos analisados.

As bases foram importadas para o MySQL, onde foram realizadas etapas de preparação e integração.

Entre os procedimentos realizados estão:

- Verificação e tratamento dos dados.
- Conversão de tipos de dados, incluindo datas.
- Relacionamento das tabelas por meio de chaves em comum.
- Utilização de consultas SQL com JOIN.
- Agregações para análise de vendas, metas e resultados financeiros.
- Criação de views para organizar consultas e facilitar a análise.

## Análise exploratória e principais descobertas

Após a integração das bases, foi realizada uma análise exploratória para compreender o comportamento das vendas e dos resultados financeiros.

### 1. Desempenho em relação às metas

O volume total de vendas foi de aproximadamente **R$ 431 mil**, enquanto a meta acumulada no período foi de aproximadamente **R$ 436 mil**.

A análise mensal permitiu identificar os períodos em que o desempenho comercial ficou acima ou abaixo das metas estabelecidas.

### 2. Comportamento mensal do lucro

Foi identificado um padrão importante na evolução dos resultados:

- De abril a setembro, a operação apresentou resultados negativos.
- De outubro a março, os resultados mensais passaram a ser positivos.

Esse comportamento indica uma diferença relevante entre os períodos e merece atenção em uma investigação sobre os fatores associados à rentabilidade.

### 3. Categorias e subcategorias

A análise por categoria mostrou diferenças de rentabilidade entre os grupos de produtos.

Na análise por subcategoria, foram identificados dois grupos com resultado negativo:

- Tables: aproximadamente -R$ 4.011.
- Electronic Games: aproximadamente -R$ 1.236.

Esses resultados ajudam a direcionar investigações mais específicas sobre a composição dos custos, preços e condições comerciais desses produtos.

## Machine Learning: previsão de itens com prejuízo

Além da análise descritiva, foi desenvolvido um modelo de classificação com o objetivo de identificar itens associados a resultados financeiros negativos.

A variável-alvo foi definida a partir do lucro:

- **0:** item sem prejuízo.
- **1:** item com prejuízo.

### Preparação e modelagem

Foram utilizadas variáveis relacionadas às características dos pedidos e dos produtos, incluindo categoria, subcategoria, estado, quantidade, valor e mês da venda.

O desenvolvimento envolveu:

- Separação entre variáveis preditoras e variável-alvo.
- Pré-processamento de variáveis categóricas e numéricas.
- Utilização de OneHotEncoder e StandardScaler.
- Construção de pipelines com Scikit-learn.
- Comparação entre Dummy Classifier, Regressão Logística e Random Forest.
- Avaliação por validação cruzada.
- Análise de importância das variáveis.

### Resultado do modelo

O Random Forest apresentou o melhor resultado entre os modelos avaliados.

| Métrica | Resultado no teste |
|---|---:|
| Acurácia | 80,22% |
| Precisão — classe de prejuízo | 68% |
| Recall — classe de prejuízo | 77% |
| F1-score — classe de prejuízo | 72% |

O modelo identificou aproximadamente 77% dos itens que realmente apresentaram prejuízo no conjunto de teste.

A análise de importância das variáveis também evidenciou a relevância do mês da venda para as previsões.

**Interpretação:** os resultados indicam que os dados possuem padrões associados à ocorrência de prejuízos. Entretanto, o desempenho preditivo precisa ser interpretado considerando as características e limitações da base utilizada.

## Conclusões

O projeto permitiu investigar diferentes dimensões do desempenho comercial, desde o acompanhamento das metas até a identificação de produtos e períodos associados a resultados negativos.

Entre os principais aprendizados, destacam-se:

- A importância de integrar diferentes fontes de dados para construir uma visão mais completa do negócio.
- A utilização de SQL para preparar e relacionar informações antes da análise.
- O papel da análise exploratória na identificação de padrões e oportunidades de investigação.
- A aplicação de Machine Learning para explorar a possibilidade de antecipar situações de prejuízo.
- A importância de avaliar modelos considerando mais de uma métrica, especialmente quando o objetivo envolve identificar resultados negativos.

## Limitações do projeto

Algumas limitações precisam ser consideradas na interpretação dos resultados:

- A base contempla aproximadamente um ano de operações, limitando a análise de padrões sazonais de longo prazo.
- Não estão disponíveis informações detalhadas sobre descontos e custos individuais dos produtos.
- A influência do mês nas previsões indica a necessidade de investigar a estabilidade do modelo em períodos futuros.
- A avaliação realizada com divisão aleatória dos dados não substitui uma validação temporal, que seria mais adequada para simular previsões de meses ainda não observados.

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

## Fonte dos dados

Bases disponibilizadas no Kaggle:

- List of Orders
- Order Details
- Sales Target

## Limitações do projeto

A análise utiliza dados referentes ao período de abril de 2018 a março de 2019. Portanto, os resultados e padrões identificados representam exclusivamente o comportamento observado nessa base.

O modelo foi avaliado por meio de uma divisão aleatória entre treinamento e teste, mantendo a distribuição das classes. Dessa forma, suas métricas representam o desempenho na classificação de registros dessa amostra.

Como o mês da venda apresentou relevância na previsão, uma avaliação temporal adicional poderia ser utilizada para investigar o desempenho do modelo em períodos posteriores aos utilizados no treinamento.

## Considerações finais

Este projeto foi desenvolvido com foco na resolução de um problema empresarial, combinando análise de dados, manipulação de bancos relacionais e técnicas de Machine Learning.

Mais do que construir um modelo preditivo, o objetivo foi compreender o comportamento comercial da empresa, identificar pontos de atenção e transformar os dados disponíveis em informações relevantes para a tomada de decisão.

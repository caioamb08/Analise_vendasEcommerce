-- Projeto de vendas e-commerce
-- Importar os 3 CSVs no banco e_commerce_data
USE e_commerce_data;

-- 1. Renomear as tabelas
RENAME TABLE `list of orders` TO list_of_orders,
             `order details`  TO order_details,
             `sales target`   TO sales_target;

-- 2. Remover linhas vazias
SET SQL_SAFE_UPDATES = 0;

DELETE FROM list_of_orders
WHERE `Order ID` = '' OR `Order ID` IS NULL;

-- 3. Converter a data de texto para DATE
UPDATE list_of_orders
SET `Order Date` = STR_TO_DATE(`Order Date`, '%d-%m-%Y');

SET SQL_SAFE_UPDATES = 1;

ALTER TABLE list_of_orders
MODIFY `Order Date` DATE;

-- 4. Base de itens (para o modelo)
CREATE OR REPLACE VIEW base_vendas AS
SELECT p.`Order ID`     AS order_id,
       p.`Order Date`   AS order_date,
       p.CustomerName   AS customer_name,
       p.State          AS state,
       p.City           AS city,
       d.Category       AS category,
       d.`Sub-Category` AS sub_category,
       d.Quantity       AS quantity,
       d.Amount         AS amount,
       d.Profit         AS profit
FROM list_of_orders AS p
JOIN order_details AS d
  ON p.`Order ID` = d.`Order ID`;

-- 5. Vendas x meta por mês e categoria (para os gráficos)
CREATE OR REPLACE VIEW vendas_x_meta AS
WITH vendas_mes AS (
    SELECT DATE_FORMAT(order_date, '%b-%y') AS mes,
           category,
           SUM(amount) AS total_vendas,
           SUM(profit) AS total_lucro,
           MIN(order_date) AS primeira_data
    FROM base_vendas
    GROUP BY mes, category
)
SELECT v.mes,
       v.primeira_data,
       v.category,
       v.total_vendas,
       m.Target AS meta,
       v.total_vendas - m.Target AS diferenca,
       v.total_lucro
FROM vendas_mes AS v
JOIN sales_target AS m
  ON v.mes = m.`Month of Order Date`
 AND v.category = m.Category;
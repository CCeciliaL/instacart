USE instacart_db;
SET SQL_SAFE_UPDATES = 0;

UPDATE orders
SET region = LOWER(TRIM(region))
WHERE region IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

SELECT * FROM `orders` LIMIT 10;

SELECT `order id`, region FROM orders;

SELECT * FROM orders WHERE `customer order rating` = 2;
SELECT * FROM orders WHERE `customer order rating` = 1;
SELECT * FROM orders WHERE `customer order rating` = 0;
orders
SELECT `region`, COUNT(*) AS region_count
FROM `orders`
GROUP BY `region`;


SELECT `customer order rating` AS customer_order_rating, 
	COUNT(*) AS rating_count
FROM `orders`
GROUP BY `customer order rating`;


SELECT `type of issue reported` AS type_of_issue_reported,
	COUNT(*) AS issue_count
FROM `orders`
GROUP BY `type of issue reported`;

SELECT 
    `customer order rating` AS customer_order_rating,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN `type of issue reported` = '' THEN 1 ELSE 0 END) AS missing_issue_count,
    ROUND(SUM(CASE WHEN `type of issue reported` = '' THEN 1 ELSE 0 END) / COUNT(*) * 100, 2) AS missing_rate_percent
FROM `orders`
GROUP BY `customer order rating`
ORDER BY customer_order_rating DESC;


SELECT `region`,
       COUNT(*) AS total_issues
FROM `orders`
WHERE `type of issue reported` IS NOT NULL 
  AND `type of issue reported` <> ''
GROUP BY `region`;


SELECT 
    `region`,
    `customer order rating` AS customer_order_rating,
    COUNT(*) AS rating_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY `region`),
        2
    ) AS rating_percent
FROM `orders`
GROUP BY `region`, `customer order rating`;


SELECT 
  region,
  `customer order rating`,
  COUNT(*) AS rating_count,
  ROUND(
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY region),
    2
  ) AS rating_percent
FROM orders
GROUP BY region, `customer order rating`
ORDER BY region, `customer order rating` DESC;

SELECT region,
	MONTH(`order delivery time`) AS month,
    AVG(`customer order rating`) AS avg_rating
FROM orders
GROUP BY region, month;





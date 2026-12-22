USE `db_shop_mart`;

-- Крок 1.1. Агрегація COUNT() + GROUP BY: кількість товарів у кожній категорії
SELECT
  `category_id`,
  COUNT(*) AS `total_products`
FROM `Products`
GROUP BY `category_id`;

-- Крок 1.2. Агрегація SUM(): загальна вартість усіх товарів на складі
SELECT
  SUM(`price` * `stock_quantity`) AS `total_stock_value`
FROM `Products`;

-- Крок 1.3. Агрегація AVG(), MIN(), MAX(): аналітика цін для категорії «Клавіатури» (category_id = 1)
SELECT
  AVG(`price`) AS `average_price`,
  MIN(`price`) AS `min_price`,
  MAX(`price`) AS `max_price`
FROM `Products`
WHERE `category_id` = 1;

-- Крок 2. Групування GROUP BY + JOIN: загальні витрати кожного клієнта
SELECT
  u.`name`,
  SUM(oi.`quantity` * oi.`price_at_purchase`) AS `total_spent`
FROM `Users` AS u
JOIN `Orders` AS o ON u.`id` = o.`user_id`
JOIN `Order_Items` AS oi ON o.`id` = oi.`order_id`
GROUP BY u.`id`, u.`name`
ORDER BY `total_spent` DESC;

-- Крок 3. Фільтрація після групування (HAVING): клієнти з витратами понад 8000 грн
SELECT
  u.`name`,
  SUM(oi.`quantity` * oi.`price_at_purchase`) AS `total_spent`
FROM `Users` AS u
JOIN `Orders` AS o ON u.`id` = o.`user_id`
JOIN `Order_Items` AS oi ON o.`id` = oi.`order_id`
GROUP BY u.`id`, u.`name`
HAVING `total_spent` > 8000
ORDER BY `total_spent` DESC;

-- Крок 4. INNER JOIN (4 таблиці): звіт по виконаних продажах ('completed')
SELECT
  u.`name` AS `customer_name`,
  p.`name` AS `product_name`,
  oi.`quantity`,
  o.`status`
FROM `Users` AS u
INNER JOIN `Orders` AS o ON u.`id` = o.`user_id`
INNER JOIN `Order_Items` AS oi ON o.`id` = oi.`order_id`
INNER JOIN `Products` AS p ON oi.`product_id` = p.`id`
WHERE o.`status` = 'completed'
ORDER BY u.`name`;

-- Крок 5. LEFT JOIN: усі користувачі та їхні замовлення (у т.ч. без замовлень)
SELECT
  u.`name` AS `customer_name`,
  o.`id` AS `order_id`
FROM `Users` AS u
LEFT JOIN `Orders` AS o ON u.`id` = o.`user_id`
ORDER BY u.`name`;

-- Крок 6. Підзапит (Subquery): товари, які жодного разу не купували
SELECT
  p.`name`
FROM `Products` AS p
WHERE p.`id` NOT IN (
  SELECT DISTINCT oi.`product_id`
  FROM `Order_Items` AS oi
);

-- Крок 7. UNION: об'єднаний список імен користувачів та назв категорій
SELECT
  u.`name` AS `item_name`,
  'User' AS `item_type`
FROM `Users` AS u
UNION
SELECT
  c.`name` AS `item_name`,
  'Category' AS `item_type`
FROM `Categories` AS c
ORDER BY `item_type`, `item_name`;

USE `db_shop_mart`;

-- 1. План виконання «ДО» створення індексу
EXPLAIN SELECT * FROM `Products` WHERE `price` = 4899.00;

-- 2. Створення індексу для колонки price
CREATE INDEX `idx_products_price` ON `Products` (`price`);

-- 3. План виконання «ПІСЛЯ» створення індексу
EXPLAIN SELECT * FROM `Products` WHERE `price` = 4899.00;

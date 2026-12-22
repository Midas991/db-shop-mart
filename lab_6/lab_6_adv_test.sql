-- ДОЗВОЛЕНО 1: читання товарів
SELECT `id`, `name`, `price` FROM `db_shop_mart`.`Products` LIMIT 5;

-- ДОЗВОЛЕНО 2: читання категорій
SELECT * FROM `db_shop_mart`.`Categories`;

-- ДОЗВОЛЕНО 3: читання дозволених колонок Users (без password_hash)
SELECT `id`, `name`, `email`, `registration_date`
FROM `db_shop_mart`.`Users`
LIMIT 5;

-- ЗАБОРОНЕНО 1: спроба прочитати приховану колонку password_hash (або SELECT * FROM Users)
SELECT `password_hash` FROM `db_shop_mart`.`Users` LIMIT 1;

-- ЗАБОРОНЕНО 2: спроба видалити товар
DELETE FROM `db_shop_mart`.`Products` WHERE `id` = 12;

USE `db_shop_mart`;

-- 1. Ціна «ДО» транзакції (13999.00)
SELECT `id`, `name`, `price`, `updated_at` FROM `Products` WHERE `id` = 6;

-- 2. Початок транзакції
START TRANSACTION;

-- 3. Помилкова зміна ціни
UPDATE `Products`
SET `price` = 999.00
WHERE `id` = 6;

-- 4. Перевірка всередині транзакції (тимчасово 999.00, updated_at заповнене)
SELECT `id`, `name`, `price`, `updated_at` FROM `Products` WHERE `id` = 6;

-- 5. Відкат транзакції
ROLLBACK;

-- 6. Ціна «ПІСЛЯ» відкату (знову 13999.00, updated_at знову NULL)
SELECT `id`, `name`, `price`, `updated_at` FROM `Products` WHERE `id` = 6;

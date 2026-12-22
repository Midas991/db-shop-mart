USE `db_shop_mart`;

-- 1. Ціна «ДО» транзакції (3899.00)
SELECT `id`, `name`, `price`, `updated_at` FROM `Products` WHERE `id` = 11;

-- 2. Початок транзакції
START TRANSACTION;

-- 3. Зміна ціни (разом із тим спрацює тригер із ЛР4 і заповнить updated_at)
UPDATE `Products`
SET `price` = 3699.00
WHERE `id` = 11;

-- 4. Фіксація змін
COMMIT;

-- 5. Ціна «ПІСЛЯ» фіксації (3699.00)
SELECT `id`, `name`, `price`, `updated_at` FROM `Products` WHERE `id` = 11;

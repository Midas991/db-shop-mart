USE `db_shop_mart`;

START TRANSACTION;

-- Крок 1. Створюємо замовлення для користувача id = 1
INSERT INTO `Orders` (`user_id`, `status`)
VALUES (1, 'pending');

-- Запам'ятовуємо ID щойно створеного замовлення
SET @new_order_id = LAST_INSERT_ID();

-- Крок 2. Додаємо позицію замовлення (2 шт. KeyChron K2 по 3199.00)
INSERT INTO `Order_Items` (`order_id`, `product_id`, `quantity`, `price_at_purchase`)
VALUES (@new_order_id, 1, 2, 3199.00);

-- Крок 3. Списуємо 2 одиниці товару зі складу (18 -> 16)
UPDATE `Products`
SET `stock_quantity` = `stock_quantity` - 2
WHERE `id` = 1;

COMMIT;

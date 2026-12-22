USE `db_shop_mart`;

-- Крок 2. Додавання нового користувача (Create - User)
-- Беремо gmail.com спеціально, щоб потім спрацював запит із LIKE '%@gmail.com'
INSERT INTO `Users` (`name`, `email`, `password_hash`) VALUES
  ('Віктор Павленко', 'viktor.pavlenko@gmail.com', '$2b$10$NewTestHashLab3ViktorPavlenko0000000000000000000001');

-- Крок 3. Додавання нового товару (Create - Product)
-- Категорія 1 = Клавіатури (товар не потрапить в Order_Items — знадобиться для підзапиту)
INSERT INTO `Products` (`name`, `description`, `price`, `stock_quantity`, `category_id`) VALUES
  ('Клавіатура Akko 5075B Plus', 'Бездротова механічна 75% клавіатура з RGB-підсвіткою.', 3899.00, 9, 1);

-- Крок 4. Оновлення ціни товару (Update - знижка на KeyChron K2 з 3499 до 3199)
UPDATE `Products`
SET `price` = 3199.00
WHERE `name` = 'Механічна клавіатура KeyChron K2';

-- Крок 5. Видалення позиції із замовлення №2 (Delete - Order_Item)
DELETE FROM `Order_Items`
WHERE `order_id` = 2 AND `product_id` = 9;

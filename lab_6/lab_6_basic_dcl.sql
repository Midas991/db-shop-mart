USE `db_shop_mart`;

-- 1. Створюємо користувача 'web_client' лише для локального підключення
CREATE USER 'web_client'@'localhost' IDENTIFIED BY 'secure_pass_123';

-- 2. Надаємо право ТІЛЬКИ на читання (SELECT) таблиці Products
GRANT SELECT ON `db_shop_mart`.`Products` TO 'web_client'@'localhost';

-- 3. Оновлюємо таблицю привілеїв
FLUSH PRIVILEGES;

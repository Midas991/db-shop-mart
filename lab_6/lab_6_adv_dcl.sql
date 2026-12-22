USE `db_shop_mart`;

-- 1. Створюємо окремого користувача для перевірки гранульованих прав
CREATE USER 'shop_analyst'@'localhost' IDENTIFIED BY 'analyst_pass_123';

-- 2. Читання довідників товарів і категорій
GRANT SELECT ON `db_shop_mart`.`Products` TO 'shop_analyst'@'localhost';
GRANT SELECT ON `db_shop_mart`.`Categories` TO 'shop_analyst'@'localhost';

-- 3. Читання Orders (без INSERT/UPDATE/DELETE)
GRANT SELECT ON `db_shop_mart`.`Orders` TO 'shop_analyst'@'localhost';

-- 4. Колонковий доступ до Users: поле password_hash приховано
GRANT SELECT (`id`, `name`, `email`, `registration_date`)
  ON `db_shop_mart`.`Users` TO 'shop_analyst'@'localhost';

-- 5. Оновлюємо привілеї та переглядаємо видані права
FLUSH PRIVILEGES;
SHOW GRANTS FOR 'shop_analyst'@'localhost';

USE `db_shop_mart`;

-- Перетворюємо дані користувача id = 1 на JSON-об'єкт
SELECT
  JSON_OBJECT(
    'user_id', `id`,
    'full_name', `name`,
    'contact_email', `email`
  ) AS `user_json_data`
FROM `Users`
WHERE `id` = 1;

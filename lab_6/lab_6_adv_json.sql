USE `db_shop_mart`;

-- Вкладений JSON: клієнт (id = 1) + масив усіх його замовлень
SELECT
  JSON_OBJECT(
    'user_id', u.`id`,
    'full_name', u.`name`,
    'email', u.`email`,
    'orders', JSON_ARRAYAGG(
      JSON_OBJECT(
        'order_id', o.`id`,
        'status', o.`status`,
        'created_at', o.`created_at`
      )
    )
  ) AS `user_orders_json`
FROM `Users` AS u
JOIN `Orders` AS o ON u.`id` = o.`user_id`
WHERE u.`id` = 1
GROUP BY u.`id`, u.`name`, u.`email`;

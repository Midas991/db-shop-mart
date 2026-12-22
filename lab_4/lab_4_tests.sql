SELECT * FROM `v_Detailed_Orders`;

-- Додаємо новий товар у категорію 2 («Миші»)
CALL `sp_AddNewProduct`(
  'Ігрова миша Logitech G305 Lightspeed',
  'Бездротова ігрова миша з сенсором HERO та живленням від AA.',
  2299.00,
  14,
  2
);

SELECT * FROM `Products` WHERE `name` = 'Ігрова миша Logitech G305 Lightspeed';


-- 1. До оновлення (updated_at має бути NULL)
SELECT `id`, `name`, `price`, `updated_at` FROM `Products` WHERE `id` = 2;

-- 2. Оновлюємо ціну (спрацьовує тригер BEFORE UPDATE)
UPDATE `Products`
SET `price` = 3999.00
WHERE `id` = 2;

-- 3. Після оновлення (ціна 3999.00, updated_at заповнено поточним часом)
SELECT `id`, `name`, `price`, `updated_at` FROM `Products` WHERE `id` = 2;


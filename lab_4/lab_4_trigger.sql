USE `db_shop_mart`;

ALTER TABLE `Products`
  ADD COLUMN `updated_at` TIMESTAMP NULL DEFAULT NULL
  AFTER `category_id`;

DELIMITER //

CREATE TRIGGER `trg_Products_BeforeUpdate`
BEFORE UPDATE ON `Products`
FOR EACH ROW
BEGIN
  SET NEW.`updated_at` = NOW();
END //

DELIMITER ;

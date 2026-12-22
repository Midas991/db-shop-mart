USE `db_shop_mart`;

DELIMITER //

CREATE PROCEDURE `sp_AddNewProduct`(
  IN p_name VARCHAR(255),
  IN p_description TEXT,
  IN p_price DECIMAL(10, 2),
  IN p_stock_quantity INT,
  IN p_category_id INT
)
BEGIN
  IF p_price <= 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Ціна товару має бути більшою за 0';
  END IF;

  IF p_stock_quantity < 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Кількість на складі не може бути від’ємною';
  END IF;

  INSERT INTO `Products` (`name`, `description`, `price`, `stock_quantity`, `category_id`)
  VALUES (p_name, p_description, p_price, p_stock_quantity, p_category_id);
END //

DELIMITER ;

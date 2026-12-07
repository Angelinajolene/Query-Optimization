USE saas_management;

CREATE TABLE IF NOT EXISTS inventory (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    stock INT NOT NULL,
    CHECK (stock >= 0)
) ENGINE=InnoDB;

INSERT INTO inventory
(product_id, product_name, stock)
VALUES
(1, 'Laptop', 20),
(2, 'Headphones', 50),
(3, 'Keyboard', 35)
ON DUPLICATE KEY UPDATE
product_name = VALUES(product_name);



START TRANSACTION;

SELECT * FROM inventory
WHERE product_id = 1
FOR UPDATE;

UPDATE inventory
SET stock = stock - 5
WHERE product_id = 1
AND stock >= 5;

SELECT * FROM inventory
WHERE product_id = 1;

COMMIT;



START TRANSACTION;

UPDATE inventory
SET stock = stock - 2
WHERE product_id = 2
AND stock >= 2;

SELECT * FROM inventory
WHERE product_id = 2;

ROLLBACK;


SELECT * FROM inventory
WHERE product_id = 2;



START TRANSACTION;

UPDATE inventory
SET stock = stock - 1
WHERE product_id = 2
AND stock >= 1;

UPDATE inventory
SET stock = stock + 1
WHERE product_id = 3;

SELECT * FROM inventory;

COMMIT;

SELECT * FROM inventory;

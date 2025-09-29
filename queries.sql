use mydb;

-- task 1
SELECT
    od.*,
    (SELECT customer_id FROM orders WHERE id = od.order_id) AS customer_id
FROM
    order_details od;

-- task 2
SELECT
   *
FROM
    order_details od
WHERE (SELECT shipper_id FROM orders WHERE id = od.order_id) = 3; 

-- task 3
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM
    (SELECT * FROM order_details WHERE quantity > 10) AS temp_table
GROUP BY
    order_id;
    
-- task 4
WITH TempOrderDetails as (
	SELECT * 
	FROM order_details 
    WHERE quantity > 10
)
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM TempOrderDetails
GROUP BY
    order_id;
    
-- task 5
use mydb;

DROP FUNCTION IF EXISTS Divide;

DELIMITER //

CREATE FUNCTION Divide(num_1 FLOAT, num_2 FLOAT)
RETURNS FLOAT
DETERMINISTIC 
NO SQL
BEGIN
    DECLARE result FLOAT;
    SET result = num_1 / num_2;
    RETURN result;
END //

DELIMITER ;

SELECT order_id, Divide(quantity, id)
FROM order_details;
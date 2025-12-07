/*1*/

SELECT products.name,
SUM(customers_employees_products.num_of_profuct)as total_sold
FROM customers_employees_products
JOIN products ON customers_employees_products.product_id = products.product_id 
GROUP BY products.name
ORDER BY total_sold DESC

/*2*/

SELECT customer_name
FROM customers join customers_employees_products
on customers.customer_id = customers_employees_products.customer_id 
GROUP BY customers.customer_name
ORDER BY SUM(num_of_profuct) DESC
LIMIT 1;

/*3*/

SELECT CONCAT('Happy Birthday, ', customer_name, '!') AS message
FROM customers
WHERE MONTH(customer_name) = MONTH(CURRENT_DATE()) AND DAY(customer_name) = 
DAY(CURRENT_DATE());

/*4*/

SELECT *
FROM customers 
JOIN customers_employees_products 
  ON customers.customer_id = customers_employees_products.customer_id
WHERE deals_date < DATE_SUB(CURDATE(), INTERVAL 6 MONTH)

/*5*/

DELIMITER //
CREATE FUNCTION get_daily_total(date_input DATE)
RETURNS DECIMAL(10, 2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10, 2);
    SET total = 0;
    SELECT SUM(num_of_product * price) INTO total
    FROM customers_employees_products
    JOIN products ON customers_employees_products.product_id = products.product_id
    WHERE deals_date = date_input;
    RETURN total;
END //
DELIMITER ;

/*6*/

SELECT customer_name
FROM customers 
JOIN customers_employees_products 
ON customers.customer_id = customers_employees_products.customer_id
GROUP BY customer_name 
ORDER BY COUNT(customers.customer_id) DESC;

/*7*/

DELIMITER //
CREATE FUNCTION get_extra_product(IDproduct INT)
RETURNS VARCHAR(45)
DETERMINISTIC
BEGIN
    DECLARE NAMEextra VARCHAR(45);
    SELECT extraProduct_name INTO NAMEextra
    FROM extraproduct
    JOIN kesherproductsextra 
    ON kesherproductsextra.ExtraProductID = extraproduct.extraproduct_id
    WHERE kesherproductsextra.productID = IDproduct;
    RETURN NAMEextra;
END //
DELIMITER ;

/*8*/

DELIMITER //
CREATE FUNCTION get_supplier_phone (product_id_input INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
  DECLARE supplier_phone VARCHAR(20);
  
  SELECT phone_number INTO supplier_phone
  FROM suppliers
  WHERE supplier_id = (
    SELECT supplier_id
    FROM kesher_product_suppliers
    WHERE product_id = product_id_input
  );
  RETURN supplier_phone;
END//
DELIMITER ;

/*9*/

DELIMITER //
CREATE FUNCTION NOTrecommended_product (alergic VARCHAR(20))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
  DECLARE Pname VARCHAR(20);
  
  SELECT product_name INTO Pname
  FROM products
  WHERE products.Alergic=alergic;
  
  RETURN Pname;
END//
DELIMITER ;

/*10*/

CREATE FUNCTION get_employees_by_expert(expert_name VARCHAR(255))
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE Ename VARCHAR(20);
    SELECT employees_name INTO Ename
    FROM employees
    WHERE employee_expert = expert_name;

    RETURN Ename;
END//
DELIMITER ;

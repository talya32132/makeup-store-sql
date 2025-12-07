/*נספחים:*/
CREATE SCHEMA `talya's_store` ;
/*צרכנים:
שאילתות הקמת הטבלאות-*/
CREATE TABLE consumers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(255) NOT NULL,
  customer_birthYear INT NOT NULL,
  customer_isAlergic BOOLEAN NOT NULL,
  customer_birthday DATE
);
/*שאילתות אכלוס הטבלאות-*/
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('1 ', 'John Doe', '1985', '0', '1985-01-01');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('2', 'Jane Doe', '1990', '1', '1990-03-20');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('3', 'Bob Smith', '1980', '0', '1980-05-10');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('4', 'Alice Johnson', '1975', '0', '1975-07-15');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('5', 'Mike Browm', '1990', '0', '1990-09-01');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('6', 'Emily Davis', '1995', '1', '1995-11-11');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('7', 'William Wilson', '2000', '0', '2000-01-01');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('8', 'Elizabeth Taylor', '1995', '0', '1995-02-14');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('9', 'Danial Anderson', '1992', '1', '1992-04-01');
INSERT INTO `sys`.`consumers` (`customer_id`, `customer_name`, `customer_birthYear`, `customer_isAlergic`, `customer_birthday`) VALUES ('10', 'Brian Wilson', '1985', '0', '1985-06-20');
/*עובדים:
שאילתות הקמת הטבלאות-*/
CREATE TABLE employees (
  employee_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  employee_name VARCHAR(50) NOT NULL,
  employee_salary DECIMAL(10,2) NOT NULL,
  employee_export VARCHAR(50) NOT NULL
);
/*שאילתות אכלוס הטבלאות-*/
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('1', 'Talya', '1500', 'manager');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('2', 'Galya', '500', 'cash');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('3', 'elior', '150', 'Storage worker');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('4', 'roei', '300', 'makeup artist ');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('5', 'shir', '100', 'Attendent ');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('6', 'sheli', '750', 'Shift Manager');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('7', 'noya', '800', 'cash');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('8', 'elia', '400', 'Storage worker');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('9', 'adir', '550', 'cleaner');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('10', 'alon', '600', 'Bodyguard');
INSERT INTO `sys`.`employees` (`employee_id`, `employee_name`, `employee_salary`, `employee_export`) VALUES ('11', 'karina', '400', 'supplier manager');

/*מוצרים:
שאילתות הקמת הטבלאות-*/
CREATE TABLE products (
  product_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(50) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  category VARCHAR(50) NOT NULL,
  company VARCHAR(50) NOT NULL,
  allergic VARCHAR(100) DEFAULT NULL
);




/*שאילתות אכלוס הטבלאות-*/
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('1', 'lipstick', '25', 'lips', 'mac', 'N/A');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('2', 'blush', '25', 'cheeks', 'rare beauty', 'N/A');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('3', 'Bronzer', '25', 'cheeks', 'chanel', 'Weat');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('4', 'Eyebrow gel', '20', 'eyebrow ', 'benefit', 'Dairy');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('5', 'mascara', '20', 'lashes', 'too faced', 'N/A');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('6', 'Primer', '35', 'fullface', 'elf', 'potatoes');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('7', 'setting spray', '25', 'fullface', 'sharlot', 'N/A');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('8', 'Concealer', '35', 'fullface', 'nars', 'Weat');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('9', 'makeup', '40', 'fullface', 'esty laoder', 'Eggs');
INSERT INTO `sys`.`products` (`product_id`, `product_name`, `price`, `category`, `company`, `allergic`) VALUES ('10', 'Highlighter', '20', 'cheeks', 'tart', 'dairy');




/*מוצרים נלווים:
שאילתות הקמת הטבלאות-*/
CREATE TABLE extra_products (
  extraproduct_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  extraProduct_name VARCHAR(50) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  company VARCHAR(50) NOT NULL
);
/*שאילתות אכלוס הטבלאות-*/
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('1', 'brush', '15', 'Colgate');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('2', 'beauty blender', '5', 'Pantene');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('3', 'powder puf', '5', 'Pantene');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('4', 'eyelash curler', '2.5', 'Dove');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('5', 'eyebrow brush', '7', 'Nivea');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('6', 'sharpener', '6', 'Gillette');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('7', 'Headband', '3.5', 'Degree');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('8', 'Makeup remover wipes', '5', 'Purell');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('9', 'eyeliner', '5', 'nars');
INSERT INTO `sys`.`extra_products` (`extraproduct_id`, `extraProduct_name`, `price`, `company`) VALUES ('10', 'makeup case', '2.5', 'Bounty');

/*ספקים:
שאילתות הקמת הטבלאות-*/
CREATE TABLE suppliers (
  suppliers_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  suppliers_name VARCHAR(50) NOT NULL,
  suppliers_country VARCHAR(50) NOT NULL,
  suppliers_phone VARCHAR(20) NOT NULL
);
/*שאילתות אכלוס הטבלאות-*/
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('1', 'Acme Inc', 'USA', '123-456-7890');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('2', 'Smith & Co', 'UK', '123-456-7891');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('3', 'XYZ Corp ', 'Japan', '123-456-7892');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('4', 'ABC Ltd', 'Australia', '123-456-7893');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('5', 'Jane Doe', 'USA', '123-456-7894');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('6', 'Bob Smith', 'UK', '123-456-7895');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('7', 'Alice Johnson', 'Japan', '123-456-7896');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('8', 'Mike Brown', 'Australia', '123-456-7897');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('9', 'William Wilson', 'USA', '123-456-7898');
INSERT INTO `sys`.`suppliers` (`suppliers_id`, `suppliers_name`, `suppliers_country`, `suppliers_phone`) VALUES ('10', 'Elizabeth Taylor', 'UK', '123-456-7899');
/*טבלאות קשר: 
טבלת קשר מוצרים-עובדים-לקוחות
שאילתות הקמת הטבלאות-*/
CREATE TABLE `sys`.`customers_employees_product` (
  `product_id` INT NOT NULL,
  `employees_id` INT NOT NULL,
  `customers_id` INT NOT NULL,
  `num_of_product` INT NULL,
  `deals_date` INT NULL,
  PRIMARY KEY (`product_id`, `employees_id`, `customers_id`),
  INDEX `employees_id_fk_idx` (`employees_id` ASC) VISIBLE,
  INDEX `customers_id_fk_idx` (`customers_id` ASC) VISIBLE,
  CONSTRAINT `product_id_fk`
    FOREIGN KEY (`product_id`)
    REFERENCES `sys`.`products` (`product_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `employees_id_fk`
    FOREIGN KEY (`employees_id`)
    REFERENCES `sys`.`employees` (`employee_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `customers_id_fk`
    FOREIGN KEY (`customers_id`)
    REFERENCES `sys`.`consumers` (`customer_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);
/*שאילתות אכלוס הטבלאות-*/
INSERT INTO `sys`.`customers_employees_product` (`product_id`, `employees_id`, `customers_id`, `num_of_product`, `deals_date`) VALUES ('8', '4', '8', '4', '1980-05-07');
INSERT INTO `sys`.`customers_employees_product` (`product_id`, `employees_id`, `customers_id`, `num_of_product`, `deals_date`) VALUES ('8', '6', '5', '1', '2000-09-01');
INSERT INTO `sys`.`customers_employees_product` (`product_id`, `employees_id`, `customers_id`, `num_of_product`, `deals_date`) VALUES ('6', '3', '7', '4', '1990-12-20');
INSERT INTO `sys`.`customers_employees_product` (`product_id`, `employees_id`, `customers_id`, `num_of_product`, `deals_date`) VALUES ('6', '7', '1', '3', '1990-01-11');
INSERT INTO `sys`.`customers_employees_product` (`product_id`, `employees_id`, `customers_id`, `num_of_product`, `deals_date`) VALUES ('5', '4', '1', '2', '1995-02-24');
INSERT INTO `sys`.`customers_employees_product` (`product_id`, `employees_id`, `customers_id`, `num_of_product`, `deals_date`) VALUES ('5', '9', '3', '1', '1995-01-11');
INSERT INTO `sys`.`customers_employees_product` (`product_id`, `employees_id`, `customers_id`, `num_of_product`, `deals_date`) VALUES ('4', '6', '4', '2', '1975-07-25');
INSERT INTO `sys`.`customers_employees_product` (`product_id`, `employees_id`, `customers_id`, `num_of_product`, `deals_date`) VALUES ('2', '2', '1', '3', '1985-11-01');





/*טבלת קשר ספקים-מוצרים
שאילתות הקמת הטבלאות-*/
CREATE TABLE `sys`.`suppliers_product` (
  `suppliers_id` INT NOT NULL,
  `product_id` INT NOT NULL,
  PRIMARY KEY (`product_id`, `suppliers_id`),
  INDEX `suppliers_id_fk_idx` (`suppliers_id` ASC) VISIBLE,
  CONSTRAINT `suppliers_id_fk`
    FOREIGN KEY (`suppliers_id`)
    REFERENCES `sys`.`suppliers` (`suppliers_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `product_id`
    FOREIGN KEY (`product_id`)
    REFERENCES `sys`.`products` (`product_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);
/*שאילתות אכלוס הטבלאות-*/
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('1', '8');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('2', '1');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('3', '2');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('4', '5');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('5', '6');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('6', '4');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('7', '8');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('8', '7');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('9', '10');
INSERT INTO `sys`.`suppliers_product` (`suppliers_id`, `product_id`) VALUES ('10', '1');

/*טבלת קשר מוצרים ומוצרים נלווים*/
ALTER TABLE `talya's_store`.`products` 
ADD CONSTRAINT `productID_fk`
  FOREIGN KEY ()
  REFERENCES `talya's_store`.`products` ()
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

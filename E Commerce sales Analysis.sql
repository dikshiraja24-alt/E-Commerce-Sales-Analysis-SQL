CREATE TABLE customers (
id INT PRIMARY KEY,
name VARCHAR(50),
city VARCHAR(50)
);

CREATE TABLE products (
id INT PRIMARY KEY,
name VARCHAR(50),
price INT
);

INSERT INTO CUSTOMERS VALUES(1,"DIKSHI","MUMBAI");
INSERT INTO CUSTOMERS VALUES(2,"VIJAY","PUNE");
INSERT INTO CUSTOMERS VALUES(3,"RAJA","DELHI");

SELECT * FROM customers;

INSERT INTO products VALUES(1,"DAKSH",100);
INSERT INTO products VALUES(2,"TARU",200);
INSERT INTO products VALUES(3,"PRINCE",300);

SELECT * FROM products;

SELECT * FROM customers WHERE CITY = "MUMBAI";
SELECT * FROM customers LIMIT 2;
SELECT * FROM customers ORDER BY name DESC;
UPDATE customers SET CITY = "ANDHERI" WHERE ID = 2;
DELETE  FROM customers WHERE ID = 3;
ALTER TABLE customers ADD COLUMN AGE INT;
ALTER TABLE customers DROP COLUMN AGE;
ALTER TABLE customers RENAME TO customer;

SELECT * 
FROM dikshi.customer as c
INNER JOIN raja.products as p
ON c.id = p.id;

SELECT * 
FROM dikshi.customer as c
LEFT JOIN raja.products as p
ON c.id = p.id;

SELECT * 
FROM dikshi.customer as c
RIGHT JOIN raja.products as p
ON c.id = p.id;

SELECT * 
FROM dikshi.customer as c
LEFT JOIN raja.products as p
ON c.id = p.id

UNION

SELECT * 
FROM dikshi.customer as c
RIGHT JOIN raja.products as p
ON c.id = p.id;

SELECT city, COUNT(*)
FROM customers
GROUP BY city;

SELECT city, COUNT(*)
FROM customers
GROUP BY city
HAVING COUNT(*) >= 1;

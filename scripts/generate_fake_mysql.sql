CREATE TABLE customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(20),
  address VARCHAR(200)
);

CREATE TABLE orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT,
  card_number VARCHAR(25),
  amount INT,
  FOREIGN KEY (order_id) REFERENCES orders(id)
);

INSERT INTO customers (name,email,phone,address)
SELECT
  CONCAT('User_',n),
  CONCAT('user',n,'@example.com'),
  CONCAT('9',LPAD(n,9,'0')),
  CONCAT('Address ',n,' India')
FROM (
  SELECT @n:=@n+1 n FROM information_schema.tables,(SELECT @n:=0)x LIMIT 1000
) t;

INSERT INTO orders (customer_id,order_date)
SELECT id, CURDATE() FROM customers;

INSERT INTO payments (order_id,card_number,amount)
SELECT
  id,
  CONCAT('4111 1111 1111 ',LPAD(id,4,'0')),
  5000
FROM orders;

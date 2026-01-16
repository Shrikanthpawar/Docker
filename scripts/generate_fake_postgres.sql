CREATE TABLE customers (
  id SERIAL PRIMARY KEY,
  name TEXT,
  email TEXT,
  phone TEXT,
  address TEXT
);

CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  customer_id INT REFERENCES customers(id),
  order_date DATE
);

CREATE TABLE payments (
  id SERIAL PRIMARY KEY,
  order_id INT REFERENCES orders(id),
  card_number TEXT,
  amount INT
);

INSERT INTO customers (name,email,phone,address)
SELECT
  'User_' || g,
  'user' || g || '@example.com',
  '9' || LPAD(g::text,9,'0'),
  'Address ' || g || ', India'
FROM generate_series(1,1000) g;

INSERT INTO orders (customer_id,order_date)
SELECT id, CURRENT_DATE FROM customers;

INSERT INTO payments (order_id,card_number,amount)
SELECT
  id,
  '4111 1111 1111 ' || LPAD(id::text,4,'0'),
  5000
FROM orders;
CREATE DATABASE Btth01_SS10;
USE Btth01_SS10;

-- b1
EXPLAIN ANALYZE 
SELECT * FROM customers 
WHERE city = 'Nantes' AND contactLastName = 'Keitel';

-- b2
CREATE INDEX idx_city ON customers(city);

-- b3
CREATE INDEX idx_customer_search ON customers(city, contactLastName);

-- b4
EXPLAIN ANALYZE 
SELECT * FROM customers 
WHERE city = 'Nantes' AND contactLastName = 'Keitel';

-- b5
-- Xóa chỉ mục đơn
DROP INDEX idx_city ON customers;

-- Xóa chỉ mục phức hợp 
DROP INDEX idx_customer_search ON customers;

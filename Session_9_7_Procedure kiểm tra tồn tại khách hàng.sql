CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);
CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES Customers(customer_id),
    amount NUMERIC(10, 2),
    order_date DATE
);
INSERT INTO Customers (customer_id, name, email)
VALUES (1, 'Nguyen Van A', 'anv@gmail.com'),
       (2, 'Tran Thi B', 'btt@gmail.com');

CREATE OR REPLACE PROCEDURE add_order(p_customer_id INT, p_amount NUMERIC)
LANGUAGE plpgsql
AS $$
    BEGIN
        IF NOT EXISTS (
            SELECT 1 FROM Customers
            WHERE customer_id = p_customer_id
        ) THEN
            RAISE EXCEPTION 'Lỗi: Khách hàng có ID % không có trong bảng', p_customer_id;
        END IF;
        INSERT INTO Orders(customer_id, amount, order_date)
        VALUES (p_customer_id, p_amount, CURRENT_DATE);
        RAISE NOTICE 'Đã thêm đơn hàng cho khách có ID %', p_customer_id;
    END;
$$;
-- 1. Tạo Procedure add_order(p_customer_id INT, p_amount NUMERIC) để thêm đơn hàng
-- 2. Kiểm tra nếu customer_id không tồn tại trong bảng Customers, sử dụng RAISE EXCEPTION để báo lỗi
-- 3. Nếu khách hàng tồn tại, thêm bản ghi mới vào bảng Orders
CALL add_order(2, 90);
CALL add_order(3, 90);
SELECT * FROM Customers;
SELECT * FROM Orders;
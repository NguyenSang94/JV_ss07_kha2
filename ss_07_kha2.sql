    CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15)
    );

    CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customer(customer_id),
    total_amount DECIMAL(10,2),
    order_date DATE
    );
    INSERT INTO customer (full_name, email, phone)
    VALUES
    ('Nguyễn Văn A', 'a@gmail.com', '0901112222'),
    ('Trần Thị B', 'b@gmail.com', '0903334444'),
    ('Lê Văn C', 'c@gmail.com', '0905556666');

    INSERT INTO orders (customer_id, total_amount, order_date)
    VALUES
    (1, 1500000, '2025-11-01'),
    (2, 2300000, '2025-11-02'),
    (1, 500000, '2025-11-03');
    -- tao 1 View tên v_order_summary hiển thị:
    --full_name, total_amount, order_date
    --(ẩn thông tin email và phone)
    CREATE VIEW v_order_summary AS
    SELECT
    c.full_name,
    o.total_amount,
    o.order_date
    FROM customer c
    JOIN orders o ON c.customer_id = o.customer_id
    WITH CHECK OPTION;


    --Viết truy vấn để xem tất cả dữ liệu từ View
    SELECT * FROM v_order_summary;

    --Cập nhật tổng tiền đơn hàng thông qua View (gợi ý: dùng WITH CHECK OPTION nếu cần)
    UPDATE v_order_summary
    SET total_amount = 1600000
    WHERE full_name = 'Nguyễn Văn A' AND order_date = '2025-11-01';

    --Tạo một View thứ hai v_monthly_sales thống kê tổng doanh thu mỗi tháng
    CREATE VIEW v_monthly_sales AS
    SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(total_amount) AS total_sales
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
    ORDER BY month;

    --Thử DROP View và ghi chú sự khác biệt giữa DROP VIEW và DROP MATERIALIZED VIEW trong PostgreSQL
    DROP MATERIALIZED VIEW v_monthly_sales;
    


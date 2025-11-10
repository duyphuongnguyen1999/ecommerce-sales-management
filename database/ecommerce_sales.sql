-- Tạo database
CREATE DATABASE IF NOT EXISTS ecommerce_sales CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE ecommerce_sales;

-- Bảng sản phẩm
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    import_price DECIMAL(10, 2) NOT NULL,
    sale_price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    import_location VARCHAR(255),
    import_date DATETIME NOT NULL,
    sale_date DATETIME,
    category VARCHAR(100),
    description TEXT,
    status ENUM('in_stock', 'sold', 'pending') DEFAULT 'in_stock',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Bảng thống kê doanh thu (tự động tính toán)
CREATE TABLE revenue_stats (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    revenue DECIMAL(12, 2),
    profit DECIMAL(12, 2),
    sale_date DATE,
    year INT,
    month INT,
    week INT,
    day_of_week INT,
    FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE,
    INDEX idx_sale_date (sale_date),
    INDEX idx_year_month (year, month)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Thêm dữ liệu mẫu
INSERT INTO
    products (
        name,
        import_price,
        sale_price,
        quantity,
        import_location,
        import_date,
        sale_date,
        category,
        status
    )
VALUES (
        'iPhone 15 Pro Max',
        25000000,
        32000000,
        1,
        'Apple Store Hà Nội',
        '2025-01-15 10:00:00',
        '2025-01-20 14:30:00',
        'Điện thoại',
        'sold'
    ),
    (
        'MacBook Air M2',
        28000000,
        35000000,
        1,
        'Apple Store Hà Nội',
        '2025-01-18 09:00:00',
        '2025-01-25 16:00:00',
        'Laptop',
        'sold'
    ),
    (
        'AirPods Pro 2',
        5000000,
        6500000,
        1,
        'Shopee Mall',
        '2025-02-01 11:00:00',
        '2025-02-02 10:00:00',
        'Phụ kiện',
        'sold'
    ),
    (
        'iPad Pro 12.9',
        22000000,
        28000000,
        1,
        'Lazada Mall',
        '2025-02-10 08:30:00',
        '2025-02-15 13:00:00',
        'Tablet',
        'sold'
    ),
    (
        'Apple Watch Ultra 2',
        18000000,
        23000000,
        1,
        'Tiki Mall',
        '2025-03-01 10:00:00',
        '2025-03-05 11:30:00',
        'Đồng hồ',
        'sold'
    ),
    (
        'Samsung Galaxy S24',
        18000000,
        24000000,
        1,
        'Samsung Store',
        '2025-03-15 14:00:00',
        '2025-03-16 09:00:00',
        'Điện thoại',
        'sold'
    ),
    (
        'Sony WH-1000XM5',
        7000000,
        9000000,
        1,
        'Shopee Mall',
        '2025-04-01 10:00:00',
        '2025-04-10 15:00:00',
        'Phụ kiện',
        'sold'
    ),
    (
        'Dell XPS 15',
        35000000,
        42000000,
        1,
        'Dell Store',
        '2025-04-20 11:00:00',
        '2025-05-01 14:00:00',
        'Laptop',
        'sold'
    ),
    (
        'Nintendo Switch OLED',
        8000000,
        10500000,
        1,
        'Game Store',
        '2025-05-15 10:00:00',
        '2025-05-16 12:00:00',
        'Gaming',
        'sold'
    ),
    (
        'Logitech MX Master 3S',
        2000000,
        2800000,
        1,
        'Lazada',
        '2025-06-01 09:00:00',
        '2025-06-20 10:30:00',
        'Phụ kiện',
        'sold'
    ),
    (
        'iPhone 14 Pro',
        20000000,
        26000000,
        2,
        'Apple Store HCM',
        '2025-07-01 10:00:00',
        NULL,
        'Điện thoại',
        'in_stock'
    ),
    (
        'Samsung Monitor 32"',
        8000000,
        11000000,
        1,
        'Samsung Store',
        '2025-08-01 14:00:00',
        NULL,
        'Màn hình',
        'in_stock'
    ),
    (
        'Razer Blade 15',
        40000000,
        48000000,
        1,
        'Razer Store',
        '2025-09-01 11:00:00',
        NULL,
        'Laptop',
        'in_stock'
    ),
    (
        'Keychron K8 Pro',
        2500000,
        3200000,
        3,
        'Shopee',
        '2025-10-01 10:00:00',
        NULL,
        'Phụ kiện',
        'in_stock'
    ),
    (
        'Meta Quest 3',
        12000000,
        16000000,
        1,
        'Meta Store',
        '2025-11-01 09:00:00',
        NULL,
        'VR',
        'in_stock'
    );

-- XÓA TRIGGER nếu đã tồn tại (để rerun an toàn)
DROP TRIGGER IF EXISTS after_product_sold;

-- Đổi delimiter để định nghĩa TRIGGER
DELIMITER //

CREATE TRIGGER after_product_sold
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    -- Chỉ ghi thống kê khi sale_date mới được set (NULL -> có giá trị)
    IF NEW.sale_date IS NOT NULL AND OLD.sale_date IS NULL THEN
        INSERT INTO revenue_stats
            (product_id, revenue, profit, sale_date, `year`, `month`, `week`, `day_of_week`)
        VALUES
            ( NEW.id,
              NEW.sale_price,
              NEW.sale_price - NEW.import_price,
              DATE(NEW.sale_date),
              YEAR(NEW.sale_date),
              MONTH(NEW.sale_date),
              WEEK(NEW.sale_date),       -- có thể đổi WEEK(NEW.sale_date, 3) nếu muốn ISO week
              DAYOFWEEK(NEW.sale_date)
            );
    END IF;
END //

-- Trả delimiter về mặc định
DELIMITER ;

-- VIEW: Sản phẩm bán chạy nhất
DROP VIEW IF EXISTS top_selling_products;
CREATE VIEW top_selling_products AS
SELECT
    p.id,
    p.name,
    p.category,
    COUNT(*) AS sold_count,
    SUM(rs.revenue) AS total_revenue,
    SUM(rs.profit)  AS total_profit
FROM products p
JOIN revenue_stats rs ON p.id = rs.product_id
WHERE p.status = 'sold'
GROUP BY p.id, p.name, p.category
ORDER BY sold_count DESC, total_revenue DESC
LIMIT 10;

-- VIEW: Sản phẩm bán nhanh nhất
DROP VIEW IF EXISTS fastest_selling_products;
CREATE VIEW fastest_selling_products AS
SELECT
    p.id,
    p.name,
    p.import_date,
    p.sale_date,
    TIMESTAMPDIFF(HOUR, p.import_date, p.sale_date) AS hours_to_sell,
    p.sale_price - p.import_price AS profit
FROM products p
WHERE p.status = 'sold'
  AND p.sale_date IS NOT NULL
ORDER BY hours_to_sell ASC
LIMIT 10;

-- VIEW: Thống kê doanh thu theo tháng
DROP VIEW IF EXISTS monthly_revenue;
CREATE VIEW monthly_revenue AS
SELECT
    `year`,
    `month`,
    COUNT(*)     AS products_sold,
    SUM(revenue) AS total_revenue,
    SUM(profit)  AS total_profit,
    AVG(profit)  AS avg_profit
FROM revenue_stats
GROUP BY `year`, `month`
ORDER BY `year` DESC, `month` DESC;
-- ============================================================================
-- Azure SQL Database Source Schema & Sample Data Setup
-- Database: sqldb-retail-source
-- Tables: dbo.products, dbo.stores, dbo.transactions
-- ============================================================================

-- 1. Create Products Table
CREATE TABLE dbo.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

-- 2. Create Stores Table (Bangladesh Retail Outlets)
CREATE TABLE dbo.stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    location VARCHAR(50) NOT NULL
);

-- 3. Create Transactions Table
CREATE TABLE dbo.transactions (
    transaction_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    store_id INT NOT NULL,
    quantity INT NOT NULL,
    transaction_date DATE NOT NULL,
    FOREIGN KEY (product_id) REFERENCES dbo.products(product_id),
    FOREIGN KEY (store_id) REFERENCES dbo.stores(store_id)
);

-- ============================================================================
-- Insert Sample Data
-- ============================================================================

-- Insert Products
INSERT INTO dbo.products (product_id, product_name, category, price) VALUES
(1, 'Wireless Mouse', 'Electronics', 950.00),
(2, 'Bluetooth Speaker', 'Electronics', 1850.00),
(3, 'Yoga Mat', 'Fitness', 750.00),
(5, 'Notebook Set', 'Stationery', 220.00),
(6, 'Water Bottle', 'Fitness', 450.00),
(7, 'Smartwatch', 'Electronics', 4500.00),
(8, 'Desk Organizer', 'Accessories', 550.00),
(9, 'Dumbbell Set', 'Fitness', 2800.00);

-- Insert Stores
INSERT INTO dbo.stores (store_id, store_name, location) VALUES
(1, 'Bashundhara City Outlet', 'Dhaka'),
(2, 'Jamuna Future Park Hub', 'Dhaka'),
(3, 'GEC Circle Flagship', 'Chattogram'),
(4, 'Zindabazar Retail Point', 'Sylhet'),
(5, 'Shaheb Bazar Plaza', 'Rajshahi');

-- Insert Transactions
INSERT INTO dbo.transactions (transaction_id, customer_id, product_id, store_id, quantity, transaction_date) VALUES
(1, 127, 8, 4, 4, '2025-03-31'),
(2, 105, 3, 4, 5, '2024-11-12'),
(3, 116, 2, 2, 3, '2025-05-01'),
(4, 120, 8, 1, 1, '2024-11-02'),
(5, 105, 5, 2, 1, '2025-03-17'),
(6, 110, 7, 3, 5, '2025-01-04'),
(7, 110, 7, 2, 5, '2025-01-01'),
(8, 126, 7, 5, 2, '2025-06-08'),
(9, 123, 1, 3, 2, '2024-10-08'),
(10, 124, 2, 2, 5, '2024-08-27'),
(11, 102, 1, 3, 2, '2024-08-11'),
(12, 108, 5, 1, 4, '2025-05-26'),
(13, 104, 3, 3, 4, '2025-05-04'),
(14, 120, 1, 4, 5, '2024-07-17'),
(15, 121, 6, 5, 5, '2025-05-19'),
(16, 118, 6, 2, 4, '2024-11-29'),
(17, 109, 8, 5, 5, '2024-07-10'),
(18, 103, 1, 4, 3, '2024-09-05'),
(19, 116, 8, 4, 4, '2024-07-14'),
(20, 130, 5, 1, 2, '2024-07-30'),
(21, 105, 1, 3, 5, '2024-10-02'),
(22, 107, 9, 3, 4, '2024-11-16'),
(23, 122, 9, 4, 2, '2025-04-30'),
(24, 125, 1, 5, 1, '2024-07-14'),
(25, 116, 8, 4, 5, '2024-12-13'),
(26, 126, 6, 2, 2, '2024-09-21'),
(27, 127, 8, 1, 1, '2024-10-10'),
(28, 101, 7, 5, 3, '2024-11-15'),
(29, 119, 9, 4, 2, '2025-06-03'),
(30, 116, 8, 4, 5, '2025-03-16');

-- Verify Source Data
SELECT * FROM dbo.transactions;
-- ミニショップ（第18〜27回）のデータベース
-- 実行すると minishop データベースを作り直し、商品5件の状態に戻す
CREATE DATABASE IF NOT EXISTS minishop DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE minishop;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS products;

-- 商品
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price INT NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    description TEXT NOT NULL
);

-- 会員（パスワードはハッシュにして保存する）
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 注文
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_price INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 注文明細
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- サンプル商品
INSERT INTO products (name, price, stock, description) VALUES
('サンプル商品1', 1000, 10, '説明1'),
('サンプル商品2', 2000, 5, '説明2'),
('サンプル商品3', 1500, 8, '説明3'),
('サンプル商品4', 3000, 3, '説明4'),
('サンプル商品5', 500, 20, '説明5');

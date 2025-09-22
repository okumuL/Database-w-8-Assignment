-- ecommerce_schema.sql

CREATE DATABASE HandCraft_store;
USE HandCraft_store;

-- Customers / Users
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  phone VARCHAR(20) NOT NULL 
  );

-- One-to-One: user_profiles
CREATE TABLE user_profiles (
  profile_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  birth_date DATE,
  gender ENUM('male','female','other') DEFAULT 'other',
  CONSTRAINT fk_profiles_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE addresses (
  address_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  street VARCHAR(255) NOT NULL,
  city VARCHAR(100) NOT NULL,
  state VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100) NOT NULL DEFAULT 'Kenya',
  phone VARCHAR(20),
  CONSTRAINT fk_addresses_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);


-- Products 
CREATE TABLE products (
  product_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  price DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  cost DECIMAL(12,2) DEFAULT 0.00
);


-- Orders 
CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT UNSIGNED NOT NULL,
  address_id INT UNSIGNED NOT NULL,
  order_number VARCHAR(50) NOT NULL UNIQUE,
  total_amount DECIMAL(12,2) NOT NULL,
  shipping_amount DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  status ENUM('pending','processing','shipped','delivered','cancelled','refunded') NOT NULL DEFAULT 'pending'
);


-- Sample seed data (small set) — optional but helps testing
INSERT INTO users (email, password_hash, phone) VALUES
('alice@example.com', 'hash_alice', '+254700000001'),
('bob@example.com', 'hash_bob', '+254700000002');

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES
(1, 'Alice', 'Kamau'),
(2, 'Bob', 'Otieno');

INSERT INTO addresses (user_id, street, city, state, postal_code, country, phone) VALUES
(1, '1 Kenyatta Ave', 'Nairobi', 'Nairobi', '00100', 'Kenya', '+254700000001'),
(2, '2 Moi Ave', 'Nairobi', 'Nairobi','00100', 'Kenya', '+254700000002');


INSERT INTO products (product_id, name, description, price, cost) VALUES
(2, 'Smartphone X', 'Flagship smartphone', 59999.00, 40000.00),
(1, 'Wireless Charger', 'Fast wireless charger', 2999.00, 1500.00);


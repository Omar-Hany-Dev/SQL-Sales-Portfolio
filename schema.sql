-- TABLE 1: CUSTOMERS
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(40) NOT NULL CHECK(LENGTH(name) >= 3),
    email VARCHAR(150) NOT NULL UNIQUE CHECK(LENGTH(email) > 10),
    phone_number VARCHAR(20) NOT NULL
);

-- TABLE 2: PRODUCTS
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL UNIQUE,
    category VARCHAR(200) NOT NULL,
    stock INT UNSIGNED NOT NULL,
    price DECIMAL(10, 2) NOT NULL CHECK(price > 0)
);

-- TABLE 3: SALES
CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK(quantity > 0),
    price DECIMAL(10, 2) NOT NULL CHECK(price > 0),
    sale_date DATE NOT NULL,
    region VARCHAR(50) NOT NULL,
    customer_id INT NOT NULL,
    CONSTRAINT fk_sales_products
    FOREIGN KEY (product_id) REFERENCES products(product_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
    CONSTRAINT fk_sales_customers
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- INSERT CUSTOMERS
INSERT INTO customers (name, email, phone_number) VALUES
('Ahmed Hassan', 'ahmed@email.com', '01012345678'),
('Fatima Ali', 'fatima@email.com', '01098765432'),
('Mohammed Sara', 'mohammed@email.com', '01055555555'),
('Layla Hassan', 'layla@email.com', '01077777777'),
('Omar Amr', 'omar@email.com', '01033333333');

-- INSERT PRODUCTS
INSERT INTO products (product_name, category, stock, price) VALUES
('HP Laptop Core i7', 'Electronics', 5, 12000.00),
('iPhone 15 Pro', 'Electronics', 8, 8500.00),
('Samsung 4K TV', 'Electronics', 3, 15000.00),
('Sony Headphones', 'Audio', 15, 2500.00),
('iPad Air', 'Tablets', 6, 6000.00);

-- INSERT SALES
INSERT INTO sales (product_id, quantity, price, sale_date, region, customer_id) VALUES
(1, 1, 12000.00, '2024-01-10', 'Cairo', 1),
(2, 2, 8500.00, '2024-01-12', 'Giza', 2),
(1, 1, 12000.00, '2024-02-05', 'Cairo', 3),
(3, 1, 15000.00, '2024-02-10', 'Alexandria', 1),
(2, 1, 8500.00, '2024-02-15', 'Giza', 4),
(4, 3, 2500.00, '2024-03-01', 'Cairo', 5),
(5, 1, 6000.00, '2024-03-10', 'Alexandria', 2),
(2, 2, 8500.00, '2024-03-15', 'Giza', 3),
(3, 1, 15000.00, '2024-04-05', 'Cairo', 4),
(1, 1, 12000.00, '2024-04-20', 'Alexandria', 5);


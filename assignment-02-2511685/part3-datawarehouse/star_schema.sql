--  DIMENSION TABLES

-- Dimension: Date
CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL
);

-- Dimension: Store
CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    store_city VARCHAR(50) NOT NULL
);

-- Dimension: Product
CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL
);


-- Fact Table: Sales
CREATE TABLE fact_sales (
    transaction_id INT PRIMARY KEY,
    date_id INT NOT NULL,
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    units_sold INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    sales_amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- Insert into dim_date
INSERT INTO dim_date VALUES
(1, '2026-01-01', 1, 2026),
(2, '2026-01-02', 1, 2026),
(3, '2026-01-03', 1, 2026),
(4, '2026-01-04', 1, 2026),
(5, '2026-01-05', 1, 2026);

-- Insert into dim_store
INSERT INTO dim_store VALUES
(1, 'Store A', 'Mumbai'),
(2, 'Store B', 'Delhi'),
(3, 'Store C', 'Bangalore'),
(4, 'Store D', 'Unknown'),
(5, 'Store E', 'Chennai');

-- Insert into dim_product
INSERT INTO dim_product VALUES
(1, 'Laptop', 'Electronics'),
(2, 'Mobile Phone', 'Electronics'),
(3, 'T-Shirt', 'Clothing'),
(4, 'Milk', 'Groceries'),
(5, 'Rice', 'Groceries');

-- Insert into fact_sales
INSERT INTO fact_sales VALUES
(101, 1, 1, 1, 2, 55000, 110000),
(102, 2, 2, 2, 3, 20000, 60000),
(103, 3, 3, 3, 5, 800, 4000),
(104, 4, 4, 4, 10, 60, 600),
(105, 5, 5, 5, 8, 100, 800),
(106, 1, 2, 1, 1, 55000, 55000),
(107, 2, 3, 2, 2, 20000, 40000),
(108, 3, 4, 3, 4, 800, 3200),
(109, 4, 5, 4, 6, 60, 360),
(110, 5, 1, 5, 7, 100, 700);




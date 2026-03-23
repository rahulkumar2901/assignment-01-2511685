-- 1. Customers Table
CREATE TABLE Customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

-- 2. Products Table
CREATE TABLE Products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
);

-- 3. Sales Representatives Table
CREATE TABLE Sales_Representatives (
    sales_rep_id VARCHAR(20) PRIMARY KEY,
    sales_rep_name VARCHAR(100) NOT NULL,
    sales_rep_email VARCHAR(100) NOT NULL,
    office_address VARCHAR(150) NOT NULL
);

-- 4. Orders Table
CREATE TABLE Orders (
    order_id VARCHAR(20) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id VARCHAR(20) NOT NULL,
    sales_rep_id VARCHAR(20) NOT NULL,

    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (sales_rep_id) REFERENCES Sales_Representatives(sales_rep_id)
);

-- 5. Order_Details Table
CREATE TABLE Order_Details (
    order_id VARCHAR(20),
    product_id VARCHAR(20),
    quantity INT NOT NULL,

    PRIMARY KEY (order_id, product_id),

    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert into Customers
INSERT INTO Customers VALUES
('C001', 'Rahul Sharma', 'rahul@gmail.com', 'Delhi'),
('C002', 'Amit Kumar', 'amit@gmail.com', 'Mumbai'),
('C003', 'Sneha Singh', 'sneha@gmail.com', 'Pune'),
('C004', 'Priya Verma', 'priya@gmail.com', 'Bangalore'),
('C005', 'Rohit Das', 'rohit@gmail.com', 'Kolkata');

-- Insert into Products
INSERT INTO Products VALUES
('P001', 'Laptop', 'Technology', 55000.00),
('P002', 'Mobile Phone', 'Technology', 20000.00),
('P003', 'Office Chair', 'Furniture', 5000.00),
('P004', 'Notebook', 'Stationery', 50.00),
('P005', 'Pen Pack', 'Stationery', 100.00);

-- Insert into Sales_Representatives
INSERT INTO Sales_Representatives VALUES
('S001', 'Raj Mehta', 'raj@sail.in', 'Delhi Office'),
('S002', 'Neha Kapoor', 'neha@sail.in', 'Mumbai Office'),
('S003', 'Arjun Patel', 'arjun@sail.in', 'Ahmedabad Office'),
('S004', 'Kavita Singh', 'kavita@sail.in', 'Bangalore Office'),
('S005', 'Vikram Shah', 'vikram@sail.in', 'Kolkata Office');

-- Insert into Orders
INSERT INTO Orders VALUES
('O001', '2026-03-10', 'C001', 'S001'),
('O002', '2026-03-12', 'C002', 'S002'),
('O003', '2026-03-15', 'C003', 'S003'),
('O004', '2026-03-18', 'C004', 'S004'),
('O005', '2026-03-20', 'C005', 'S005');

-- Insert into Order_Details
INSERT INTO Order_Details VALUES
('O001', 'P001', 2),
('O001', 'P003', 1),
('O002', 'P002', 3),
('O003', 'P004', 10),
('O004', 'P005', 5),
('O005', 'P001', 1),
('O005', 'P002', 2);
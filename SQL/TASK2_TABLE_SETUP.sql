
USE apexplanet_sales;

-- Create customers table
CREATE TABLE customers (
    Customer_Key INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID VARCHAR(50),
    Customer_Name VARCHAR(100),
    Age DOUBLE,
    Gender VARCHAR(20),
    City VARCHAR(100)
);

INSERT INTO customers (
    Customer_ID, Customer_Name, Age, Gender, City
)
SELECT DISTINCT
    Customer_ID, Customer_Name, Age, Gender, City
FROM sales_raw;


-- Create products table
CREATE TABLE products (
    Product_Key INT AUTO_INCREMENT PRIMARY KEY,
    Product VARCHAR(100),
    Category VARCHAR(100),
    UNIQUE (Product, Category)
);

INSERT INTO products (Product, Category)
SELECT DISTINCT Product, Category
FROM sales_raw;


-- Create sales table
CREATE TABLE sales (
    Sales_Key INT AUTO_INCREMENT PRIMARY KEY,
    Order_ID VARCHAR(50),
    Order_Date DATE,
    Customer_Key INT,
    Product_Key INT,
    Quantity INT,
    Unit_Price DOUBLE,
    Total_Sales DOUBLE,
    FOREIGN KEY (Customer_Key)
        REFERENCES customers(Customer_Key),
    FOREIGN KEY (Product_Key)
        REFERENCES products(Product_Key)
);


-- Populate sales table
INSERT INTO sales (
    Order_ID, Order_Date, Customer_Key, Product_Key,
    Quantity, Unit_Price, Total_Sales
)
SELECT
    sr.Order_ID,
    STR_TO_DATE(sr.Order_Date, '%Y-%m-%d'),
    c.Customer_Key,
    p.Product_Key,
    sr.Quantity,
    sr.Unit_Price,
    sr.Total_Sales
FROM sales_raw sr
JOIN customers c
    ON sr.Customer_ID = c.Customer_ID
    AND sr.Customer_Name = c.Customer_Name
    AND sr.Age <=> c.Age
    AND sr.Gender <=> c.Gender
    AND sr.City <=> c.City
JOIN products p
    ON sr.Product = p.Product
    AND sr.Category = p.Category;

-- Dimension Tables

CREATE TABLE dim_customers (
customer_id INT PRIMARY KEY,
customer_name VARCHAR(100),
city VARCHAR(100)
);

CREATE TABLE dim_products (
product_id INT PRIMARY KEY,
product_name VARCHAR(100),
category VARCHAR(100)
);

CREATE TABLE dim_date (
date_id DATE PRIMARY KEY,
year INT,
month INT,
day INT
);

-- Fact Table

CREATE TABLE fact_sales (
sale_id INT PRIMARY KEY,
customer_id INT,
product_id INT,
date_id DATE,
quantity INT,
revenue INT,

FOREIGN KEY (customer_id) REFERENCES dim_customers(customer_id),
FOREIGN KEY (product_id) REFERENCES dim_products(product_id),
FOREIGN KEY (date_id) REFERENCES dim_date(date_id)
);

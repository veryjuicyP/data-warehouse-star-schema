-- Customers

INSERT INTO dim_customers VALUES
(1,'Alice','New York'),
(2,'Bob','Chicago'),
(3,'Charlie','San Francisco');

-- Products

INSERT INTO dim_products VALUES
(1,'Laptop','Electronics'),
(2,'Phone','Electronics'),
(3,'Shoes','Fashion');

-- Dates

INSERT INTO dim_date VALUES
('2024-01-01',2024,1,1),
('2024-01-02',2024,1,2),
('2024-02-01',2024,2,1);

-- Sales Facts

INSERT INTO fact_sales VALUES
(1,1,1,'2024-01-01',1,1000),
(2,2,2,'2024-01-02',2,1200),
(3,1,3,'2024-02-01',1,150);

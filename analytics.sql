-- Total Revenue

SELECT SUM(revenue) AS total_revenue
FROM fact_sales;


-- Revenue by Product

SELECT p.product_name,
SUM(f.revenue) AS revenue
FROM fact_sales f
JOIN dim_products p ON f.product_id = p.product_id
GROUP BY p.product_name;


-- Revenue by City

SELECT c.city,
SUM(f.revenue) AS revenue
FROM fact_sales f
JOIN dim_customers c ON f.customer_id = c.customer_id
GROUP BY c.city;


-- Monthly Revenue

SELECT d.month,
SUM(f.revenue) AS revenue
FROM fact_sales f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.month;

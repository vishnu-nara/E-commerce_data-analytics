CREATE DATABASE ecommerce_analytics;
SHOW DATABASES;
USE ecommerce_analytics;

SHOW TABLES;

SELECT COUNT(*) AS total_rows
FROM flipkart_products;

/* Business Queries*/
# 1. What is the overall revenue and sales performance?
SELECT
    SUM(revenue) AS total_revenue,
    SUM(units_sold) AS total_units_sold,
    COUNT(DISTINCT product_id) AS total_products,
    AVG(final_price) AS avg_selling_price,
    AVG(rating) AS avg_rating
FROM flipkart_products;
# 2. Which categories generate the most revenue and units sold?
SELECT
    category,
    SUM(revenue) AS revenue,
    SUM(units_sold) AS units_sold
FROM flipkart_products
GROUP BY category
ORDER BY revenue DESC;
# 3. Which are the top 10 products by revenue?
SELECT
    product_id,
    product_name,
    category,
    revenue,
    units_sold
FROM flipkart_products
ORDER BY revenue DESC
LIMIT 10;
# 4. Which brands generate the most revenue?
SELECT
    brand,
    SUM(revenue) AS revenue
FROM flipkart_products
GROUP BY brand
ORDER BY revenue DESC;
# 5. Which sellers generate the most revenue?
SELECT
    seller,
    SUM(revenue) AS revenue,
    SUM(units_sold) AS units_sold,
    AVG(seller_rating) AS avg_seller_rating
FROM flipkart_products
GROUP BY seller
ORDER BY revenue DESC;
# 6. How does revenue vary over time?
SELECT
    listing_year,
    listing_month,
    SUM(revenue) AS revenue
FROM flipkart_products
GROUP BY listing_year, listing_month
ORDER BY listing_year, listing_month;
# 7. How do discounts relate to sales?
SELECT
    CASE
        WHEN discount_percent < 10 THEN '0-9%'
        WHEN discount_percent < 30 THEN '10-29%'
        WHEN discount_percent < 50 THEN '30-49%'
        ELSE '50%+'
    END AS discount_band,
    SUM(units_sold) AS units_sold,
    SUM(revenue) AS revenue
FROM flipkart_products
GROUP BY discount_band
ORDER BY revenue DESC;
# 8. Which products have high sales but low stock?
SELECT
    product_id,
    product_name,
    units_sold,
    stock_available,
    revenue
FROM flipkart_products
WHERE units_sold > 1000
  AND stock_available < 100;
# 9. Which products have high inventory but low sales?
SELECT
    product_id,
    product_name,
    stock_available,
    units_sold,
    inventory_value
FROM flipkart_products
WHERE stock_available > 1000
  AND units_sold < 100;
# 10. What are the top products within each category?
SELECT *
FROM (
    SELECT
        product_id,
        product_name,
        category,
        revenue,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY revenue DESC
        ) AS category_rank
    FROM flipkart_products
) ranked
WHERE category_rank <= 3;

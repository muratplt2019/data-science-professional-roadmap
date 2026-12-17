SELECT
    category,
    COUNT(*) AS product_count
FROM ecommerce.products
GROUP BY category
HAVING COUNT(*) >= 3;


SELECT
    category,
    AVG(unit_price) AS average_price
FROM ecommerce.products
GROUP BY category
HAVING AVG(unit_price) > 1200;
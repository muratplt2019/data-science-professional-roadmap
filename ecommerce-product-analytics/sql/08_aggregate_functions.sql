SELECT COUNT(product_id)
FROM ecommerce.products;

SELECT
    AVG(unit_price),
    MIN(unit_price),
    MAX(unit_price)
FROM ecommerce.products;

SELECT
    category,
    COUNT(product_id)
FROM ecommerce.products
GROUP BY category;

SELECT
    category,
    AVG(unit_price) AS average_price
FROM ecommerce.products
GROUP BY category
ORDER BY average_price DESC;
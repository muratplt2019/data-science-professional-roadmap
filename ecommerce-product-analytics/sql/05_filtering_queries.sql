SELECT
    product_name,
    category,
    unit_price
FROM ecommerce.products
WHERE category='Electronics' and unit_price > 1000
ORDER BY unit_price DESC;
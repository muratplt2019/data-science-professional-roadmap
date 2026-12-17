SELECT
    product_name,
    category,
    unit_price
FROM ecommerce.products
WHERE category = 'Electronics'
ORDER BY unit_price DESC;
SELECT
    product_name,
    category,
    unit_price
FROM ecommerce.products
ORDER BY  unit_price DESC
LIMIT 2;

SELECT DISTINCT
    category
FROM ecommerce.products;

SELECT
    first_name,
    last_name,
    email,
    country,
    city,
    signup_date
FROM ecommerce.customers
WHERE city IS NULL;

SELECT
    product_name,
    category,
    unit_price
FROM ecommerce.products
WHERE product_name ILIKE '%mouse%';
SELECT
    product_name,
    category,
    unit_price
FROM ecommerce.products
WHERE category='Electronics' OR category = 'Accessories';


SELECT
    product_name,
    category,
    unit_price
FROM ecommerce.products
WHERE unit_price BETWEEN 800 AND 2000;


SELECT
    product_name,
    category,
    unit_price
FROM ecommerce.products
WHERE category IN ('Electronics', 'Accessories');

SELECT
    product_name,
    category,
    unit_price
FROM ecommerce.products
WHERE product_name LIKE '%Mouse%';
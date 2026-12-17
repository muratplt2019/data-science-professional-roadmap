SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.status
FROM ecommerce.orders AS o
RIGHT JOIN ecommerce.customers AS c
    ON o.customer_id = c.customer_id
ORDER BY c.customer_id;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.status
FROM ecommerce.customers AS c
FULL OUTER JOIN ecommerce.orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id NULLS LAST, o.order_id;

SELECT
    c.first_name,
    c.last_name,
    p.product_name,
    p.unit_price
FROM ecommerce.customers AS c
CROSS JOIN ecommerce.products AS p
ORDER BY c.first_name, c.last_name, p.product_name;

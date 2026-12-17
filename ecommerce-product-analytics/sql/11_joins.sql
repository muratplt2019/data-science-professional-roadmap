SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    o.order_date,
    o.status
FROM ecommerce.orders AS o
INNER JOIN ecommerce.customers AS c
    ON o.customer_id = c.customer_id
ORDER BY o.order_date;


SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    o.order_date,
    o.status
FROM ecommerce.orders AS o
INNER JOIN ecommerce.customers AS c
    ON o.customer_id = c.customer_id
WHERE o.status = 'completed'
ORDER BY o.order_date;
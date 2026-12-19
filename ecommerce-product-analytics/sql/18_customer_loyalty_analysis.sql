SELECT
    customer_id,
    COUNT(*) AS order_count
FROM ecommerce.orders
WHERE status = 'completed'
GROUP BY customer_id
ORDER BY customer_id ASC;

SELECT
    customer_id,
    COUNT(*) AS order_count
FROM ecommerce.orders
WHERE status = 'completed'
GROUP BY customer_id
HAVING COUNT(*) >= 2
ORDER BY customer_id ASC;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS order_count
FROM ecommerce.customers AS c
INNER JOIN ecommerce.orders AS o
    ON c.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING COUNT(o.order_id) >= 2
ORDER BY c.customer_id ASC;

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM ecommerce.customers AS c
INNER JOIN ecommerce.orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN ecommerce.order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING COUNT(DISTINCT o.order_id) >= 2
   AND SUM(oi.quantity * oi.unit_price) > 4000
ORDER BY total_spent DESC;

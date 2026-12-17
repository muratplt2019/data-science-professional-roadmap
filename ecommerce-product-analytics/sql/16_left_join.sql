SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent
FROM ecommerce.customers AS c
LEFT JOIN ecommerce.orders AS o
    ON o.customer_id = c.customer_id
    AND o.status = 'completed'
LEFT JOIN ecommerce.order_items AS oi
    ON oi.order_id = o.order_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spent DESC;
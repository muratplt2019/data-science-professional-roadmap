SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent,
    COALESCE(
        ROUND(
            SUM(oi.quantity * oi.unit_price)
            / NULLIF(COUNT(DISTINCT o.order_id), 0), 2
        ), 0
    ) AS average_order_value
FROM ecommerce.customers AS c
LEFT JOIN ecommerce.orders AS o
    ON c.customer_id = o.customer_id
    AND o.status = 'completed'
LEFT JOIN ecommerce.order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spent DESC;
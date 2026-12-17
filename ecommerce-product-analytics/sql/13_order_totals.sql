SELECT
    o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM ecommerce.orders AS o
INNER JOIN ecommerce.order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY o.order_id
ORDER BY order_total DESC;
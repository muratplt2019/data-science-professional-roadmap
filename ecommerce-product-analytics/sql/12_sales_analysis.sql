SELECT
    o.order_id,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS line_total
FROM ecommerce.orders AS o
INNER JOIN ecommerce.order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN ecommerce.products AS p
    ON oi.product_id = p.product_id
WHERE o.status = 'completed'
ORDER BY line_total DESC;
--müşterinin kaç farklı tamamlanmış siparişi var?
--toplam ne kadar harcamış?
--ortalama sipariş değeri.

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(oi.quantity * oi.unit_price) AS total_spent,
    SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id) AS average_order_value
FROM ecommerce.customers AS c
INNER JOIN ecommerce.orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN ecommerce.order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC;
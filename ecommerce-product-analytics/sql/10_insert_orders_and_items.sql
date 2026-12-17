-- Bu script tekrar çalıştırılabilir olsun.
-- Sadece örnek sipariş verilerini sıfırlar.
TRUNCATE TABLE
    ecommerce.order_items,
    ecommerce.orders
RESTART IDENTITY;

INSERT INTO ecommerce.orders
    (customer_id, order_date, status)
VALUES
    (1, '2026-03-10 10:15:00', 'completed'),
    (2, '2026-03-12 14:30:00', 'completed'),
    (1, '2026-04-02 09:20:00', 'completed'),
    (3, '2026-04-05 16:10:00', 'completed'),
    (4, '2026-04-18 11:45:00', 'cancelled'),
    (5, '2026-05-01 13:00:00', 'completed'),
    (2, '2026-05-08 17:25:00', 'completed'),
    (3, '2026-05-15 12:40:00', 'completed');

INSERT INTO ecommerce.order_items
    (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 2, 650.00),
    (1, 3, 1, 900.00),

    (2, 2, 1, 1850.00),
    (2, 4, 1, 1200.00),

    (3, 5, 1, 2100.00),

    (4, 1, 1, 650.00),
    (4, 4, 2, 1200.00),

    (5, 5, 1, 2100.00),

    (6, 2, 1, 1850.00),
    (6, 3, 1, 900.00),

    (7, 1, 3, 650.00),

    (8, 3, 2, 900.00),
    (8, 5, 1, 2100.00);
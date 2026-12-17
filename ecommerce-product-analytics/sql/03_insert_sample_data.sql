INSERT INTO ecommerce.customers
    (first_name, last_name, email, country, city, signup_date)
VALUES
    ('Ahmet', 'Yilmaz', 'ahmet.yilmaz@example.com', 'Turkey', 'Istanbul', '2026-01-10'),
    ('Elif', 'Kaya', 'elif.kaya@example.com', 'Turkey', 'Ankara', '2026-01-15'),
    ('Mehmet', 'Demir', 'mehmet.demir@example.com', 'Turkey', 'Diyarbakir', '2026-02-01'),
    ('Zeynep', 'Aydin', 'zeynep.aydin@example.com', 'Turkey', 'Izmir', '2026-02-10'),
    ('Can', 'Arslan', 'can.arslan@example.com', 'Turkey', 'Bursa', '2026-03-05');

INSERT INTO ecommerce.products
    (product_name, category, unit_price)
VALUES
    ('Wireless Mouse', 'Electronics', 650.00),
    ('Mechanical Keyboard', 'Electronics', 1850.00),
    ('Laptop Stand', 'Accessories', 900.00),
    ('USB-C Hub', 'Accessories', 1200.00),
    ('Webcam', 'Electronics', 2100.00);
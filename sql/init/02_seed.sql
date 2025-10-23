INSERT INTO customers (name, email, created_at) VALUES
 ('Alice', 'alice@example.com', NOW() - INTERVAL '120 days'),
 ('Bob',   'bob@example.com',   NOW() - INTERVAL '90 days'),
 ('Cara',  'cara@example.com',  NOW() - INTERVAL '35 days'),
 ('Dan',   'dan@example.com',   NOW() - INTERVAL '10 days')
ON CONFLICT DO NOTHING;

INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
 (1, DATE '2025-07-05', 'delivered', 120.00),
 (1, DATE '2025-08-09',  'delivered',  60.00),
 (2, DATE '2025-08-04',  'cancelled',  10.00),
 (2, DATE '2025-08-14',  'shipped',   200.00),
 (3, DATE '2025-09-23',  'placed',    150.00),
 (3, DATE '2025-10-08',  'delivered',  50.00),
 (4, DATE '2025-10-16',   'delivered',  75.00);

INSERT INTO order_items (order_id, product, quantity, unit_price) VALUES
 (1, 'Widget A', 2, 30.00), (1, 'Widget B', 1, 60.00),
 (2, 'Widget C', 3, 20.00),
 (3, 'Widget D', 1, 10.00),
 (4, 'Widget A', 5, 40.00),
 (5, 'Widget E', 3, 50.00),
 (6, 'Widget B', 1, 50.00),
 (7, 'Widget A', 3, 25.00);

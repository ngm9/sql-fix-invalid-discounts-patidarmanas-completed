-- Current update query used by the team (unsafe: affects all rows)
UPDATE products
SET discount_percent = 0;

-- Example query to review current discounts
SELECT id, name, price, discount_percent
FROM products
ORDER BY id;

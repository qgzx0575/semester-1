-- 1. How many restaurants does Leeds Eats have?
-- SELECT COUNT(*) FROM restaurants -- 30

-- 2. What is the most expensive menu item's price? And the cheapest?
-- SELECT * FROM menu_items ORDER BY price DESC LIMIT 1; -- Lasagne at 15.95
-- SELECT * FROM menu_items ORDER BY price ASC LIMIT 1; -- Egg fried rice at 3.5

-- 3. What is the average rating of an order? Round it to 2 decimal places and name the column sensibly.
-- SELECT ROUND(AVG(rating), 2) FROM reviews; -- 3.81

-- 4. How many menu items are vegetarian?
-- SELECT COUNT(*) FROM menu_items WHERE is_vegetarian = 1; -- 144 items

-- 5. What is the total of all delivery fees Leeds Eats has charged?
-- SELECT SUM(delivery_fee) FROM orders -- 3,083.24

-- 6. How many orders were placed in November 2026?
-- SELECT COUNT(*) FROM orders WHERE order_time < '2026-12-01' AND order_time >= '2026-11-01' -- 125

-- 7. SELECT COUNT(*), COUNT(phone) FROM customers; Will the two numbers be the same? What does the difference tell you?
-- SELECT COUNT(*) FROM customers; -- 180 items
-- SELECT COUNT(phone) FROM customers; -- 124 items; because phone isn't mandatory
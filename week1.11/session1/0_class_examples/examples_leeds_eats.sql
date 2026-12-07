-- ======================================================================

-- Outer joins and subqueries: slides 1 to 13, in slide order.
-- Open it with: sqlite3 leeds_eats.db
-- The normalisation examples are in examples_driver_rota.sql.
-- ======================================================================

.headers on
.mode column


-- ======================================================================
-- PART 1: WHAT'S MISSING? (OUTER JOINS)
-- ======================================================================

-- ----------------------------------------------------------------------
-- Slide 1: Recap, questions 4 and 5
-- ----------------------------------------------------------------------

-- Q4: each order_id with the customer's name
SELECT o.order_id, c.name
FROM orders o
JOIN customers c
  ON o.customer_id = c.customer_id;

-- Q5: how many times each reward has been used.
-- An inner join, so the unused reward doesn't appear.
SELECT rw.name, COUNT(rt.reward_id) AS uses
FROM rewards rw
JOIN reward_transactions rt
  ON rw.reward_id = rt.reward_id
GROUP BY rw.name;

-- ----------------------------------------------------------------------
-- Slide 4: The reward nobody used
-- Last week's Eat Points query (D2). An INNER JOIN keeps only rows that
-- match on both sides, so a reward that has never been used disappears.
-- ----------------------------------------------------------------------

SELECT * FROM rewards;                    -- every reward, including the gold one

SELECT rw.name, COUNT(*) AS uses
FROM reward_transactions rt
JOIN rewards rw
  ON rt.reward_id = rw.reward_id
GROUP BY rw.name
ORDER BY uses DESC;                       -- the gold reward is missing


-- ----------------------------------------------------------------------
-- Slide 5: INNER JOIN vs LEFT JOIN
-- Run both and compare the number of rows.
-- With a LEFT JOIN, the table after FROM is the one whose rows are all kept.
-- ----------------------------------------------------------------------

-- Inner join: matches only
SELECT rw.name, rt.order_id
FROM rewards rw
JOIN reward_transactions rt
  ON rw.reward_id = rt.reward_id;

-- Left join: every reward; no match means NULL on the right-hand side
SELECT rw.name, rt.order_id
FROM rewards rw
LEFT JOIN reward_transactions rt
  ON rw.reward_id = rt.reward_id;


-- ----------------------------------------------------------------------
-- Slide 6: Finding the rows with no match
-- Pattern: "Which A has no B?"
--   FROM A LEFT JOIN B ON ... WHERE B.key IS NULL
-- Test the right table's primary key: it can only be NULL if there was
-- no match. Remember from week 1: = NULL never works. Always IS NULL.
-- Expect 3 restaurants. Ask why the business would want to know.
-- ----------------------------------------------------------------------

SELECT r.name
FROM restaurants r
LEFT JOIN orders o
  ON r.restaurant_id = o.restaurant_id
WHERE o.order_id IS NULL;


-- ----------------------------------------------------------------------
-- Slide 7: Quick practice
-- The thing you want a full list of goes on the left.
-- Short on time? Students write just the FROM ... LEFT JOIN line.
-- ----------------------------------------------------------------------

-- 1. Drivers who have never delivered an order
SELECT d.name
FROM drivers d
LEFT JOIN orders o ON d.driver_id = o.driver_id
WHERE o.order_id IS NULL;

-- 2. Menu items that have never been ordered
SELECT m.name
FROM menu_items m
LEFT JOIN order_items oi ON m.item_id = oi.item_id
WHERE oi.order_id IS NULL;

-- 3. Orders that have no review (the 0..1 claim from Session 3)
SELECT o.order_id
FROM orders o
LEFT JOIN reviews r ON o.order_id = r.order_id
WHERE r.review_id IS NULL;

-- 4. Customers who don't have a loyalty account
SELECT c.name
FROM customers c
LEFT JOIN loyalty_accounts la ON c.customer_id = la.customer_id
WHERE la.account_id IS NULL;


-- ----------------------------------------------------------------------
-- Slide 8: RIGHT and FULL OUTER JOIN
-- ----------------------------------------------------------------------

-- RIGHT JOIN: the same result as slide 5's LEFT JOIN, with the tables swapped
SELECT rw.name, rt.order_id
FROM reward_transactions rt
RIGHT JOIN rewards rw
  ON rt.reward_id = rw.reward_id;

-- FULL OUTER JOIN: every row from both tables.
-- Here it matches the LEFT JOIN, because every transaction has a reward.
-- Ask: when would the FULL version show extra rows?
SELECT rw.name, rt.order_id
FROM rewards rw
FULL OUTER JOIN reward_transactions rt
  ON rw.reward_id = rt.reward_id;


-- ----------------------------------------------------------------------
-- Slide 9: Counting zeros: COUNT(*) gets it wrong
-- COUNT(*) counts rows. The gold reward still has one row (full of NULLs),
-- so it counts 1. COUNT(rt.reward_id) skips NULLs and gives 0.
-- ----------------------------------------------------------------------

SELECT rw.name,
       COUNT(*)            AS wrong,
       COUNT(rt.reward_id) AS right
FROM rewards rw
LEFT JOIN reward_transactions rt
  ON rw.reward_id = rt.reward_id
GROUP BY rw.name;


-- ----------------------------------------------------------------------
-- Slide 10: What's missing? (example email)
-- "Which menu items have never been ordered? Include the restaurant_id."
-- ----------------------------------------------------------------------

SELECT m.restaurant_id, m.name
FROM menu_items m
LEFT JOIN order_items oi
  ON m.item_id = oi.item_id
WHERE oi.order_id IS NULL;


-- ======================================================================
-- PART 2: SUBQUERIES
-- ======================================================================

-- ----------------------------------------------------------------------
-- Slide 11: A query inside a query
-- "Which menu items cost more than the average price?"
-- The inner query runs first and gives one value; the outer query uses it.
-- ----------------------------------------------------------------------

-- Two steps: find the average, then copy the number in by hand
SELECT AVG(price) FROM menu_items;

SELECT name, price
FROM menu_items
WHERE price > 9.54;                      

-- One query: stays right when the prices change
SELECT name, price
FROM menu_items
WHERE price > (
  SELECT AVG(price)
  FROM menu_items
);


-- ----------------------------------------------------------------------
-- Slide 12: IN and NOT IN
-- "Which customers have never placed an order?" Two ways, same answer.
-- ----------------------------------------------------------------------

-- Part 1 way: LEFT JOIN ... IS NULL
SELECT c.name
FROM customers c
LEFT JOIN orders o
  ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- New way: NOT IN keeps customers whose ID isn't on the list
SELECT name
FROM customers
WHERE customer_id NOT IN (
  SELECT customer_id
  FROM orders
);

-- IN does the opposite: customers who are on the list
SELECT name
FROM customers
WHERE customer_id IN (
  SELECT customer_id
  FROM orders
);


-- ----------------------------------------------------------------------
-- Slide 13: The NULL trap
-- "Which customers have never referred anyone?"
-- referred_by is often NULL. NOT IN means "not equal to every item", and
-- comparing with NULL is never true, so no row passes.
-- ----------------------------------------------------------------------

-- Returns 0 rows
SELECT name
FROM customers
WHERE customer_id NOT IN (
  SELECT referred_by
  FROM customers
);

-- See why: the list contains NULLs
SELECT referred_by FROM customers;

-- Fix: remove the NULLs inside the subquery
SELECT name
FROM customers
WHERE customer_id NOT IN (
  SELECT referred_by
  FROM customers
  WHERE referred_by IS NOT NULL
);

-- The LEFT JOIN version doesn't have the trap
SELECT c.name
FROM customers c
LEFT JOIN customers r
  ON c.customer_id = r.referred_by
WHERE r.customer_id IS NULL;

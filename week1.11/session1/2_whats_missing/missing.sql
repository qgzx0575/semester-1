-- Email #7
-- how many delivered orders from each driver - including none - sort lowest first
-- SELECT d.driver_id, COUNT(o.order_id) FROM drivers d LEFT JOIN orders o ON d.driver_id = o.driver_id GROUP BY d.driver_id ORDER BY COUNT(o.order_id) ASC; 

-- Email #8
-- list restaurants that have no reviews and no orders
SELECT re.name FROM restaurants re LEFT JOIN orders o ON re.restaurant_id = o.restaurant_id LEFT JOIN reviews rv ON o.order_id = rv.order_id WHERE o.order_id IS NULL GROUP BY re.name;
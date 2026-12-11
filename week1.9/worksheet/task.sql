.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- Q1: For each membership type, show the type, the total number of trips taken, and the total cost of those trips (rounded to two decimal places). Sort the results by number of trips, highest first.
SELECT m.membership, COUNT(*), ROUND(SUM(t.cost), 2) FROM members m JOIN trips t ON m.member_id = t.member_id GROUP BY m.membership ORDER BY COUNT(*) DESC;

-- Q2: For each member who has taken more than 10 trips, show their first name, last name, and the total number of trips. Sort by total trips highest to lowest, or last name alphabetically if they have the same number of trips.
SELECT m.first_name, m.last_name, COUNT(*) FROM members m JOIN trips t ON m.member_id = t.member_id GROUP BY m.member_id, m.first_name, m.last_name HAVING COUNT(*) > 10 ORDER BY COUNT(*) DESC, m.last_name ASC;

-- Q3: For every trip over 60 minutes, show the trip ID, the last name of the person who took it, the name of the station it began at, and its duration in minutes. Sort by longest trip first.
SELECT t.trip_id, m.last_name, s.name, t.duration_mins FROM trips t JOIN members m ON t.member_id = m.member_id JOIN stations s ON t.start_station = s.station_id WHERE t.duration_mins > 60 ORDER BY t.duration_mins DESC;

-- Q4: For each station where more than 5 trips began in November 2026, show the station's name and the number of trips that started in November. Sort by busiest station first, or by station name alphabetically if they are equally busy.
SELECT s.name, COUNT(*) FROM trips t JOIN stations s ON t.start_station = s.station_id WHERE t.start_time >= '2026-11-01' AND t.start_time < '2026-12-01' GROUP BY s.station_id, s.name HAVING COUNT(*) > 5 ORDER BY COUNT(*) DESC, s.name ASC;

-- Q5: For every member who has spent over £50 on trips on electric bikes, show their last name and the total amount they have spent (rounded to 2 decimal places), sorted by biggest spender first.
SELECT m.last_name, ROUND(SUM(t.cost), 2) FROM members m JOIN trips t ON m.member_id = t.member_id JOIN bikes b ON t.bike_id = b.bike_id WHERE b.bike_type = 'electric' GROUP BY m.member_id, m.last_name HAVING SUM(t.cost) > 50 ORDER BY ROUND(SUM(t.cost), 2) DESC;
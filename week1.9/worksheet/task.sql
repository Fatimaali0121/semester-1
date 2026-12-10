.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- Query 1
SELECT m.membership,
    COUNT(t.trip_id) AS total_trips,
    ROUND(SUM(t.cost), 2) AS total_cost
FROM members m 
JOIN trips t ON m.member_id = t.member_id 
GROUP BY m.membership
ORDER BY total_trips DESC;

-- Query 2
SELECT m.first_name,
    m.last_name,
    COUNT(t.trip_id) AS total_trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.member_id
HAVING total_trips > 10
ORDER BY total_trips DESC, m.last_name ASC;

-- Query 3
SELECT t.trip_id,
    m.last_name,
    s.name,
    t.duration_mins
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- Query 4
SELECT s.name,
    COUNT(t.trip_id) AS november_trips
FROM stations s
JOIN trips t ON s.station_id = t.start_station
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.station_id
HAVING november_trips > 5
ORDER BY november_trips DESC, s.name ASC;

-- Query 5
SELECT m.last_name,
    ROUND(SUM(t.cost), 2) AS total_spent
FROM members m 
JOIN trips t ON m.member_id = t.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE LOWER(b.bike_type) = 'electric'
GROUP BY m.member_id
HAVING SUM(t.cost) > 50
ORDER BY total_spent DESC;
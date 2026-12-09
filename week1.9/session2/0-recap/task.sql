.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- 1.
SELECT name FROM drivers;

-- 2.
SELECT name, price FROM menu_items
WHERE price > 10;

-- 3. 
SELECT name, postcode FROM restaurants 
WHERE postcode LIKE '%LS2%';

-- 4. 
-- The mistake in the query is that WHERE placed after ORDER BY which is wrong, WHERE should come first.
SELECT name FROM restaurants WHERE cuisine = 'Thai' ORDER BY name LIMIT 3 ;

--5 
-- The degree of the relation is 3.

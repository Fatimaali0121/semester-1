.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- BRONZE

--All the columns of drivers
SELECT * FROM drivers;

--Names and prices of every menu item
SELECT name, price FROM menu_items;

--Rerstaurants serving indian food 
SELECT name FROM restaurants
WHERE cuisine = 'Indian';


-- SILVER

-- "I'm vegetarian and I've only got £8. What could I order? Cheapest first, please."
SELECT name, price FROM menu_items 
WHERE is_vegetarian = 1 and price <= 8
ORDER BY price ASC;

--"Show me the 10 most recent cancelled orders."
SELECT * FROM orders
WHERE status = 'cancelled'
ORDER BY order_id DESC LIMIT 10;



-- GOLD

-- "Some orders from October look stuck: they still say 'placed'. Find them for the support team.“

SELECT * FROM orders
WHERE status = 'placed'
AND order_time LIKE '%2026-10%';

-- "We're thinking of launching a 'late-night favourites' menu. How many orders are placed at 21:00 or later, out of all orders?"

SELECT COUNT (*) FROM orders
WHERE order_time LIKE '%21:%' 
OR order_time LIKE '%22:%' 
OR order_time LIKE '%23:%'
OR order_time LIKE '%00:%' 
--NOTE!!: ASK THE TUTOR WHAT bout orders spotted at 1am of 2 is what i wrote correct?? 
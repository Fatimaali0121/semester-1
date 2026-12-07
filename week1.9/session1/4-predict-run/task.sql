.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- A (11) (tried to not write WHERE in different line and it worked)
SELECT name FROM restaurants WHERE hygiene_rating = 5;

-- B (8)
SELECT name FROM restaurants
WHERE postcode LIKE '%LS6%'; 

--C (4)
SELECT name FROM restaurants 
WHERE cuisine = 'Italian';

--D (2) (AND is worked out before OR, musrt use brackets to say specificly what you mean)
SELECT name FROM restaurants 
WHERE (cuisine = 'Italian' OR  cuisine = 'Thai') AND hygiene_rating = 5;


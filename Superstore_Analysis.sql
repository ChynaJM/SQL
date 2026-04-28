-- 1. Finding the Top 2 Highest Rated Items
SELECT item_name, average_rating 
FROM superstore 
ORDER BY average_rating DESC 
LIMIT 2;

-- 2. Calculating Total Inventory Value
SELECT SUM(price * stock_quantity) AS 'Total Stock Value'
FROM superstore;

-- 3. Finding Unique Categories
SELECT DISTINCT category 
FROM superstore;

-- 4. Filtering Categories by Average Price (The "Double Bouncer")
SELECT category, AVG(price) AS 'Average Price'
FROM superstore
WHERE average_rating >= 4.5
GROUP BY category
HAVING AVG(price) > 100;

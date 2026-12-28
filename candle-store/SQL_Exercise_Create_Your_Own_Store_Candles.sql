-- Create your own store — a cozy candle shop
-- Copy and paste this whole file, run it once, then write your own SELECT queries on it.
-- All data is fictional practice data.

DROP TABLE IF EXISTS candles;

CREATE TABLE candles (
  id INTEGER PRIMARY KEY,
  name TEXT,
  scent TEXT,
  size TEXT,
  price REAL,
  stock INTEGER,
  rating REAL
);

-- 18 items, more than the 15 required
INSERT INTO candles VALUES (1, "Morning Light", "Citrus", "Small", 18.00, 24, 4.6);
INSERT INTO candles VALUES (2, "Morning Light", "Citrus", "Large", 32.00, 12, 4.7);
INSERT INTO candles VALUES (3, "Rainy Day", "Lavender", "Small", 19.00, 30, 4.8);
INSERT INTO candles VALUES (4, "Rainy Day", "Lavender", "Large", 34.00, 8, 4.9);
INSERT INTO candles VALUES (5, "Forest Walk", "Pine", "Small", 20.00, 18, 4.5);
INSERT INTO candles VALUES (6, "Forest Walk", "Pine", "Large", 36.00, 10, 4.6);
INSERT INTO candles VALUES (7, "Sunday Baking", "Vanilla", "Small", 21.00, 22, 4.9);
INSERT INTO candles VALUES (8, "Sunday Baking", "Vanilla", "Large", 38.00, 15, 4.8);
INSERT INTO candles VALUES (9, "Sea Breeze", "Ocean", "Small", 18.00, 26, 4.4);
INSERT INTO candles VALUES (10, "Sea Breeze", "Ocean", "Large", 33.00, 9, 4.5);
INSERT INTO candles VALUES (11, "Autumn Leaves", "Cinnamon", "Small", 22.00, 14, 4.7);
INSERT INTO candles VALUES (12, "Autumn Leaves", "Cinnamon", "Large", 39.00, 7, 4.8);
INSERT INTO candles VALUES (13, "Rose Garden", "Rose", "Small", 24.00, 20, 4.6);
INSERT INTO candles VALUES (14, "Rose Garden", "Rose", "Large", 42.00, 6, 4.7);
INSERT INTO candles VALUES (15, "Quiet Night", "Sandalwood", "Small", 23.00, 16, 4.8);
INSERT INTO candles VALUES (16, "Quiet Night", "Sandalwood", "Large", 41.00, 5, 4.9);
INSERT INTO candles VALUES (17, "Fresh Linen", "Cotton", "Small", 17.00, 28, 4.3);
INSERT INTO candles VALUES (18, "Fresh Linen", "Cotton", "Large", 31.00, 11, 4.4);

-- Try these, in order, and check your answers:
--
-- 1. Order all items by price, cheapest first
-- SELECT * FROM candles ORDER BY price ASC;
-- Cheapest: Fresh Linen Small $17.00. Most expensive: Rose Garden Large $42.00.
--
-- 2. Order all items by price, most expensive first
-- SELECT * FROM candles ORDER BY price DESC;
--
-- 3. One statistic about the items: average, highest, lowest, and count
-- SELECT AVG(price), MAX(price), MIN(price), COUNT(*) FROM candles;
-- Check: COUNT(*) = 18, MAX(price) = 42.00, MIN(price) = 17.00, AVG(price) = 28.22 (508.00 / 18)
--
-- 4. Total stock in the shop
-- SELECT SUM(stock) FROM candles;
-- Check: 281
--
-- 5. Average price by scent
-- SELECT scent, AVG(price) FROM candles GROUP BY scent;
-- Check: Citrus 25.00, Lavender 26.50, Pine 28.00, Vanilla 29.50, Ocean 25.50, Cinnamon 30.50, Rose 33.00, Sandalwood 32.00, Cotton 24.00
--
-- 6. Only the large candles, cheapest first
-- SELECT name, price FROM candles WHERE size = "Large" ORDER BY price ASC;
--
-- 7. The best rated candles
-- SELECT name, scent, rating FROM candles WHERE rating >= 4.8 ORDER BY rating DESC;

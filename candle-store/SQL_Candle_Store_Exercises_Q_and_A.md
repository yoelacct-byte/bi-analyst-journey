# SQL Practice — Create Your Own Store: Candle Shop

## The store data

A cozy candle shop. One table, 18 items, 7 columns.

```sql
CREATE TABLE candles (
  id INTEGER PRIMARY KEY,
  name TEXT,
  scent TEXT,
  size TEXT,
  price REAL,
  stock INTEGER,
  rating REAL
);
```

| id | name | scent | size | price | stock | rating |
|---:|---|---|---|---|---:|---:|---:|
| 1 | Morning Light | Citrus | Small | 18 | 24 | 4.6 |
| 2 | Morning Light | Citrus | Large | 32 | 12 | 4.7 |
| 3 | Rainy Day | Lavender | Small | 19 | 30 | 4.8 |
| 4 | Rainy Day | Lavender | Large | 34 | 8 | 4.9 |
| 5 | Forest Walk | Pine | Small | 20 | 18 | 4.5 |
| 6 | Forest Walk | Pine | Large | 36 | 10 | 4.6 |
| 7 | Sunday Baking | Vanilla | Small | 21 | 22 | 4.9 |
| 8 | Sunday Baking | Vanilla | Large | 38 | 15 | 4.8 |
| 9 | Sea Breeze | Ocean | Small | 18 | 26 | 4.4 |
| 10 | Sea Breeze | Ocean | Large | 33 | 9 | 4.5 |
| 11 | Autumn Leaves | Cinnamon | Small | 22 | 14 | 4.7 |
| 12 | Autumn Leaves | Cinnamon | Large | 39 | 7 | 4.8 |
| 13 | Rose Garden | Rose | Small | 24 | 20 | 4.6 |
| 14 | Rose Garden | Rose | Large | 42 | 6 | 4.7 |
| 15 | Quiet Night | Sandalwood | Small | 23 | 16 | 4.8 |
| 16 | Quiet Night | Sandalwood | Large | 41 | 5 | 4.9 |
| 17 | Fresh Linen | Cotton | Small | 17 | 28 | 4.3 |
| 18 | Fresh Linen | Cotton | Large | 31 | 11 | 4.4 |

Check totals: 18 candles, total stock 281, total price $508.00, average price $28.22, cheapest $17.00, most expensive $42.00.

Note: rows 9 and 10 are Ocean, not Vanilla. That was the one data fix in this set.

---

## Part 1 — The project itself

**Question:** Order all items by price, and show at least one statistic about the items.

**What it means in plain words:** Show the shop list cheapest first, then tell me something about the whole shop in one number, like how many items there are, or the average price.

```sql
SELECT * FROM candles ORDER BY price ASC;
SELECT COUNT(*) FROM candles;
SELECT COUNT(scent) FROM candles;
SELECT MAX(price) FROM candles;
SELECT MIN(price) FROM candles;
SELECT AVG(price) FROM candles;
```

**Answers:** ORDER BY price ASC starts with Fresh Linen Small $17.00 and ends with Rose Garden Large $42.00. COUNT(*) = 18. COUNT(scent) = 18, because no scent is blank. MAX(price) = 42.00. MIN(price) = 17.00. AVG(price) = 28.22.

---

## Part 2 — Filter practice (WHERE)

**1. Show all candles that cost more than $30.**
Plain words: keep only the expensive ones, over $30.
```sql
SELECT * FROM candles WHERE price > 30;
```
Answer: 9 rows.

**2. Show all candles that cost $20 or less.**
Plain words: keep only the cheap ones, $20 or under.
```sql
SELECT * FROM candles WHERE price <= 20;
```
Answer: 5 rows.

**3. Show all Large candles only.**
Plain words: keep only the Large size.
```sql
SELECT * FROM candles WHERE size = "Large";
```
Answer: 9 rows.

**4. Show all Small candles with a rating of 4.8 or higher.**
Plain words: keep a row only if both things are true at the same time: Small, and rating 4.8 or more.
```sql
SELECT * FROM candles WHERE size = "Small" AND rating >= 4.8;
```
Answer: 3 rows — Rainy Day Small, Sunday Baking Small, Quiet Night Small.

**5. Show all candles with the scent Lavender or Vanilla.**
Plain words: keep a row if either one is true: Lavender, or Vanilla.
```sql
SELECT * FROM candles WHERE scent = "Lavender" OR scent = "Vanilla";
```
Answer: 4 rows. The shorter way is `WHERE scent IN ("Lavender", "Vanilla")`.

**6. Show all candles that are not Citrus.**
Plain words: keep everything except Citrus.
```sql
SELECT * FROM candles WHERE scent <> "Citrus";
```
Answer: 16 rows. `<>` means not equal. `!=` means the same thing.

**7. Show all candles with a price between $20 and $35, inclusive.**
Plain words: keep prices from $20 up to $35, including $20 and $35 themselves.
```sql
SELECT * FROM candles WHERE price >= 20 AND price <= 35;
```
Answer: 9 rows. The shorter way is `WHERE price BETWEEN 20 AND 35`.

**8. Show all candles with stock less than 10.**
Plain words: keep only the low-stock ones.
```sql
SELECT * FROM candles WHERE stock < 10;
```
Answer: 5 rows.

**9. Show all candles where the name starts with "S".**
Plain words: keep names that start with S. `%` means any letters after that.
```sql
SELECT * FROM candles WHERE name LIKE "S%";
```
Answer: 4 rows — Sunday Baking Small and Large, Sea Breeze Small and Large. Remember the space after LIKE: `LIKE "S%"`, not `LIKE"S%"`.

**10. Show all candles with a rating of 4.9, ordered by price from cheapest to most expensive.**
Plain words: keep only the 4.9 ones, then sort them by price, cheapest first.
```sql
SELECT * FROM candles WHERE rating = 4.9 ORDER BY price ASC;
```
Answer: 3 rows — Sunday Baking Small $21, Rainy Day Large $34, Quiet Night Large $41.

---

## Part 3 — GROUP BY examples

Plain words for GROUP BY: split the rows into piles first, then do one calculation per pile. No GROUP BY means one answer for the whole shop.

**1. Average price by scent.**
Plain words: one pile per scent, average the price in each pile.
```sql
SELECT scent, AVG(price) FROM candles GROUP BY scent;
```
Answer: 9 rows. Citrus $25.00, Lavender $26.50, Pine $28.00, Vanilla $29.50, Ocean $25.50, Cinnamon $30.50, Rose $33.00, Sandalwood $32.00, Cotton $24.00.

**2. Total stock by size.**
Plain words: one pile per size, add up the stock in each pile.
```sql
SELECT size, SUM(stock) FROM candles GROUP BY size;
```
Answer: Small 187, Large 94. Total 281.

**3. How many candles in each size.**
Plain words: one pile per size, count the rows in each pile.
```sql
SELECT size, COUNT(name) FROM candles GROUP BY size;
```
Answer: Small 9, Large 9. `COUNT(*)` gives the same answer here, because no name is blank. `COUNT(*)` counts all rows. `COUNT(name)` counts only rows where name is not blank.

Rule to remember: every column in the SELECT must be either in the GROUP BY, or inside an aggregate function like AVG, SUM, COUNT, MAX, MIN.

---

## Part 4 — Harder filtering and grouping

**1. Show the average price and total stock for each size, ordered by average price from highest to lowest.**
Plain words: split by size, work out the average price and total stock for each size, then put the higher average first.
```sql
SELECT size, AVG(price), SUM(stock) FROM candles GROUP BY size ORDER BY AVG(price) DESC;
```
Answer: Large — average $36.22, stock 94. Small — average $20.22, stock 187. Without GROUP BY, this would give one row for the whole shop instead of one row per size. DESC means highest first. ASC means lowest first.

**2. Show each scent, and how many candles there are in that scent, but only for scents with more than 1 candle.**
Plain words: split by scent, count each pile, then keep only piles with more than 1 candle.
```sql
SELECT scent, COUNT(*) FROM candles GROUP BY scent HAVING COUNT(*) > 1;
```
Answer: 9 rows, each with a count of 2. `HAVING COUNT(*) = 2` gives the same 9 rows here, because every scent has exactly 2. The difference: `> 1` means 2 or more, `= 2` means exactly 2. If a scent had 3 candles, `> 1` would keep it and `= 2` would drop it.

**3. Show each scent, and its average rating, but only for scents whose average rating is 4.7 or higher. Order by average rating, highest first.**
Plain words: split by scent, average the rating in each pile, then keep only piles whose average is 4.7 or more.
```sql
SELECT scent, AVG(rating) FROM candles GROUP BY scent HAVING AVG(rating) >= 4.7 ORDER BY AVG(rating) DESC;
```
Answer: 4 rows — Lavender 4.85, Vanilla 4.85, Sandalwood 4.85, Cinnamon 4.75. You must use HAVING here, not WHERE, because AVG() does not exist until after grouping. `WHERE AVG(rating) >= 4.7` gives an error: misuse of aggregate function.

**4. Show the most expensive candle in each size.**
Plain words: split by size, take the highest price in each pile. This question was missing from the submitted list, so it is added here.
```sql
SELECT size, MAX(price) FROM candles GROUP BY size;
```
Answer: Small $24.00, Large $42.00.

**5. Show the cheapest Large candle for each scent.**
Plain words: first keep only Large candles, then split what is left by scent, then take the lowest price in each pile.
```sql
SELECT scent, MIN(price) FROM candles WHERE size = "Large" GROUP BY scent;
```
Answer: 9 rows — Citrus $32.00, Lavender $34.00, Pine $36.00, Vanilla $38.00, Ocean $33.00, Cinnamon $39.00, Rose $42.00, Sandalwood $41.00, Cotton $31.00. In this shop there is only 1 Large candle per scent, so the cheapest Large per scent is just the Large price for that scent. The cheapest Large in the whole shop is different: Fresh Linen Large, $31.00, from `SELECT name, MIN(price) FROM candles WHERE size = "Large";` with no GROUP BY.

**6. Show all candles with a price over $30 and a rating of 4.8 or higher, ordered by rating first, then by price.**
Plain words: keep only rows where both are true, then sort by rating first, then by price.
```sql
SELECT * FROM candles WHERE price > 30 AND rating >= 4.8 ORDER BY rating DESC, price ASC;
```
Answer: 4 rows — Rainy Day Large $34.00, 4.9; Quiet Night Large $41.00, 4.9; Sunday Baking Large $38.00, 4.8; Autumn Leaves Large $39.00, 4.8. Use ORDER BY to sort. GROUP BY is for splitting into piles and adding up, not for sorting.

**7. Show all candles where the stock is low — less than 10 — or the price is over $40. How many rows do you get?**
Plain words: keep a row if either one is true: low stock, or price over $40.
```sql
SELECT * FROM candles WHERE stock < 10 OR price > 40;
```
Answer: 5 rows — Rainy Day Large, Sea Breeze Large, Autumn Leaves Large, Rose Garden Large, Quiet Night Large. The two price-over-$40 candles are already in the low-stock list, so OR does not add extra rows. Total stays at 5, not 7.

**8. Show each size, and the average price of Large and Small separately, but only include candles with a rating of 4.6 or higher.**
Plain words: first throw away candles rated under 4.6, then split what is left by size, then average the price in each pile.
```sql
SELECT size, AVG(price) FROM candles WHERE rating >= 4.6 GROUP BY size;
```
Answer: Small — average $21.00, from 5 candles. Large — average $37.43, from 7 candles. WHERE runs before GROUP BY, so it filters rows first.

**9. Add a new column called price_band that says "Budget" if price is under $20, "Mid" if price is $20 to $35, and "Premium" if price is over $35. Show name, price and price_band, ordered by price.**
Plain words: make a new label for each row, based on its price. Do not change the table. CASE WHEN makes the label just for this one query.
```sql
SELECT name, price, CASE WHEN price < 20 THEN "Budget" WHEN price <= 35 THEN "Mid" ELSE "Premium" END AS price_band FROM candles ORDER BY price ASC;
```
Answer: 18 rows, cheapest first. Budget: 4 candles. Mid: 9 candles. Premium: 5 candles. Note: the submitted version had a typo, `prcie_band`. The correct spelling is `price_band`.

**10. Show the top 3 most expensive candles in the whole shop.**
Plain words: sort by price, most expensive first, then keep only the first 3 rows.
```sql
SELECT name, price FROM candles ORDER BY price DESC LIMIT 3;
```
Answer: Rose Garden Large $42.00, Quiet Night Large $41.00, Autumn Leaves Large $39.00.

---

## Part 5 — WHERE or HAVING, and CASE WHEN

### WHERE or HAVING

Plain words for the difference: WHERE filters rows, before grouping. HAVING filters groups, after grouping. If the filter uses an aggregate — AVG, SUM, COUNT, MAX, MIN — use HAVING, because WHERE cannot use an aggregate. If the filter uses a single row's value — price, stock, size — use WHERE. Order of work: WHERE first, then GROUP BY, then HAVING.

**1. Show each scent and its average price, but only for scents whose average price is over $28.00.**
```sql
SELECT scent, AVG(price) FROM candles GROUP BY scent HAVING AVG(price) > 28;
```
Answer: 4 rows — Vanilla $29.50, Cinnamon $30.50, Rose $33.00, Sandalwood $32.00. Pine is exactly $28.00, so it is not included.

**2. Show each size and its total stock, but only include candles that cost more than $25.00 in the total.**
```sql
SELECT size, SUM(stock) FROM candles WHERE price > 25 GROUP BY size;
```
Answer: only 1 row — Large, stock 94. No Small candle costs over $25, so the Small group disappears after the WHERE filter.

**3. Show each scent and how many candles it has, but only for scents with a total stock of more than 30.**
```sql
SELECT scent, COUNT(name) FROM candles GROUP BY scent HAVING SUM(stock) > 30;
```
Answer: 5 rows, each with a count of 2 — Citrus, Lavender, Vanilla, Ocean, Cotton.

**4. Show each size and its highest rating, but only for sizes where the highest rating is 4.9.**
```sql
SELECT size, MAX(rating) FROM candles GROUP BY size HAVING MAX(rating) = 4.9;
```
Answer: 2 rows — Small 4.9, Large 4.9.

**5. Show the average rating for each scent, but only include Large candles, and only show scents whose average rating is 4.7 or higher. This one needs both WHERE and HAVING.**
```sql
SELECT scent, AVG(rating) FROM candles WHERE size = "Large" GROUP BY scent HAVING AVG(rating) >= 4.7;
```
Answer: 6 rows — Citrus 4.7, Lavender 4.9, Vanilla 4.8, Cinnamon 4.8, Rose 4.7, Sandalwood 4.9.

### CASE WHEN

Plain words for CASE WHEN: test each row, one test at a time, in order. The first test that is true wins. ELSE is what to show if no test matched. END closes the CASE, like a closing bracket. `AS` gives the new column a readable name in the result. It does not change the number, only the label on top of the column.

**6. Add a column stock_level that says "Low" if stock is under 10, "OK" if stock is 10 to 20, and "Plenty" if stock is over 20. Show name, stock and stock_level, ordered by stock from lowest to highest.**
```sql
SELECT name, stock, CASE WHEN stock < 10 THEN "Low" WHEN stock <= 20 THEN "OK" ELSE "Plenty" END AS stock_level FROM candles ORDER BY stock ASC;
```
Answer: 5 Low, 8 OK, 5 Plenty. Total 18. You do not need to write `>= 10` in the second test, because anything under 10 was already caught by the first test.

**7. Add a column rating_label that says "Top rated" if rating is 4.8 or higher, otherwise "Good". Show name, rating and rating_label, ordered by rating from highest to lowest.**
```sql
SELECT name, rating, CASE WHEN rating >= 4.8 THEN "Top rated" ELSE "Good" END AS rating_label FROM candles ORDER BY rating DESC;
```
Answer: 7 "Top rated", 11 "Good".

**8. Add a column value that says "Good deal" if price is under $20 and rating is 4.7 or higher, otherwise "Regular". Show name, price, rating and value.**
```sql
SELECT name, price, rating, CASE WHEN price < 20 AND rating >= 4.7 THEN "Good deal" ELSE "Regular" END AS value FROM candles ORDER BY value, price ASC, rating DESC;
```
Answer: only 1 "Good deal" — Rainy Day Small, $19.00, rating 4.8 — and 17 "Regular". In ORDER BY, put a comma between each sort column: `ORDER BY price ASC, rating DESC`.

**9. Use CASE WHEN inside a GROUP BY: show, for each price_band — Budget under $20, Mid $20 to $35, Premium over $35 — how many candles there are, and the average rating in that band.**
```sql
SELECT CASE WHEN price < 20 THEN "Budget" WHEN price <= 35 THEN "Mid" ELSE "Premium" END AS price_band, COUNT(*) AS candle_count, AVG(rating) AS avg_rating FROM candles GROUP BY CASE WHEN price < 20 THEN "Budget" WHEN price <= 35 THEN "Mid" ELSE "Premium" END;
```
Answer: Budget — 4 candles, average rating 4.53. Mid — 9 candles, 4.61. Premium — 5 candles, 4.76. Two fixes from the first try: `<=` is the correct operator, not `=<`. And `price_band` is only a name made up in the SELECT, not a real column, so the safe way is to repeat the whole CASE in the GROUP BY instead of grouping by the name.

**10. Combine them: show each scent, its average price, and a CASE WHEN column that says "Pricey scent" if the average price is over $30, otherwise "Affordable scent".**
```sql
SELECT scent, AVG(price), CASE WHEN AVG(price) > 30 THEN "Pricey scent" ELSE "Affordable scent" END AS price_band FROM candles GROUP BY scent ORDER BY AVG(price) ASC;
```
Answer: 3 "Pricey scent" — Cinnamon $30.50, Sandalwood $32.00, Rose $33.00 — and 6 "Affordable scent", ordered by average price lowest first, Cotton $24.00 at the top. No HAVING is needed here, because the CASE goes on the average after grouping.

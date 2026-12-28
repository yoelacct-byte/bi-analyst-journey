# Pokemon Data Dig

Khan Academy Project: Data dig. I picked Pokemon stats.
Source: https://gist.github.com/pamelafox/26b9357c6120d3d0d27c2b90c950e8c6

One table. 800 Pokemon. 13 columns.

```sql
CREATE TABLE pokemon(
  Number     INTEGER,
  Name       TEXT PRIMARY KEY,
  Type_1     TEXT,
  Type_2     TEXT,
  Total      INTEGER,
  HP         INTEGER,
  Attack     INTEGER,
  Defense    INTEGER,
  Sp_Atk     INTEGER,
  Sp_Def     INTEGER,
  Speed      INTEGER,
  Generation INTEGER,
  Legendary  TEXT
);
```

Type_2 is blank for Pokemon with only one type. Legendary is text, "True" or "False". Total is HP + Attack + Defense + Sp_Atk + Sp_Def + Speed.

800 Pokemon in total. Average Total is 435.10. Highest is 780. Lowest is 180. Generations 1 to 6. 65 are Legendary. 735 are not.

I used it like a team builder app. Which Pokemon are strong, fast, tanks, or good for beginners?

## A. Average, max, and min

**1. Average, highest, and lowest Total?**
```sql
SELECT AVG(Total), MAX(Total), MIN(Total) FROM pokemon;
```
Average 435.10. Highest 780. Lowest 180.

**2. Average HP, Attack, Defense, Sp_Atk, Sp_Def and Speed?**
```sql
SELECT AVG(HP), AVG(Attack), AVG(Defense), AVG(Sp_Atk), AVG(Sp_Def), AVG(Speed) FROM pokemon;
```
HP 69.26. Attack 79.00. Defense 73.84. Sp_Atk 72.82. Sp_Def 71.90. Speed 68.28.

**3. Fastest, highest HP, highest Attack?**
Sort by one stat, highest first, keep the first row.
```sql
SELECT name, Speed FROM pokemon ORDER BY Speed DESC LIMIT 1;
SELECT name, HP FROM pokemon ORDER BY HP DESC LIMIT 1;
SELECT name, Attack FROM pokemon ORDER BY Attack DESC LIMIT 1;
```
Fastest is DeoxysSpeed Forme, Speed 180. Highest HP is Blissey, HP 255. Highest Attack is MewtwoMega Mewtwo X, Attack 190.

**4. Average Total, Legendary vs not Legendary?**
Split into two groups, then average Total in each group.
```sql
SELECT Legendary, COUNT(*), AVG(Total) FROM pokemon GROUP BY Legendary ORDER BY AVG(Total) DESC;
```
True: 65 Pokemon, average 637.38. False: 735 Pokemon, average 417.21.

## B. Numbers per category, with HAVING

WHERE filters rows before grouping. HAVING filters groups after grouping. If the filter uses AVG, SUM, COUNT, MAX or MIN, use HAVING. WHERE cannot use those.

**5. Average Total for each Type_1, only types over 450?**
```sql
SELECT Type_1, AVG(Total) FROM pokemon GROUP BY Type_1 HAVING AVG(Total) > 450 ORDER BY AVG(Total) DESC;
```
6 rows. Dragon 550.53, Steel 487.70, Flying 485.00, Psychic 475.95, Fire 458.08, Rock 453.75.

**6. How many Pokemon in each Type_1, only types with more than 30?**
```sql
SELECT Type_1, Count(*) FROM pokemon GROUP BY Type_1 HAVING Count(*) > 30 ORDER BY Count(*) DESC;
```
12 rows. Water 112, Normal 98, Grass 70, Bug 69, Psychic 57, Fire 52, Rock 44, Electric 44, Ground 32, Ghost 32, Dragon 32, Dark 31.

**7. Average Speed for each Generation, only generations over 70?**
```sql
SELECT Generation, AVG(Speed) FROM pokemon GROUP BY Generation HAVING AVG(Speed) > 70 ORDER BY AVG(Speed) DESC;
```
2 rows. Generation 1 is 72.58. Generation 4 is 71.34. The rest are under 70.

**8. Average Attack for each Type_1, only types over 80?**
```sql
SELECT Type_1, AVG(Attack) FROM pokemon GROUP BY Type_1 HAVING AVG(Attack) > 80 ORDER BY AVG(Attack) DESC;
```
7 rows. Dragon 112.13, Fighting 96.78, Ground 95.75, Rock 92.86, Steel 92.70, Dark 88.39, Fire 84.77.

## C. New groups, with CASE

CASE WHEN tests each row in order. The first true test wins. ELSE is for the rest. END closes it. AS just gives the new column a name.

Grouping by the alias, like GROUP BY strength_group, works in Khan Academy. It may not work in other SQL. The safe way is to repeat the whole CASE in GROUP BY.

**9. Strength group from Total. Under 300 Beginner, 300 to 499 Mid, 500 to 599 Strong, 600 and over Elite. How many in each?**
```sql
SELECT COUNT(*), CASE WHEN Total < 300 THEN "Beginner" WHEN Total < 500 THEN "Mid" WHEN Total < 600 THEN "Strong" ELSE "Elite" END AS strength_group FROM pokemon GROUP BY strength_group;
```
Beginner 102. Mid 451. Strong 162. Elite 85.

**10. Role from Attack and Defense. Attack higher is Attacker, Defense higher is Defender, equal is Balanced. How many in each?**
```sql
SELECT COUNT(*), CASE WHEN Attack > Defense THEN "Attacker" WHEN Defense > Attack THEN "Defender" ELSE "Balanced" END AS role FROM pokemon GROUP BY role;
```
Attacker 433. Defender 298. Balanced 69.

**11. Speed group. Under 50 Slow, 50 to 89 Medium, 90 and over Fast. Average Attack in each?**
```sql
SELECT AVG(Attack), CASE WHEN Speed < 50 THEN "Slow" WHEN Speed < 90 THEN "Medium" ELSE "Fast" END AS speed_group FROM pokemon GROUP BY speed_group;
```
Slow 65.10, 217 Pokemon. Medium 76.71, 366 Pokemon. Fast 96.76, 217 Pokemon. Fast Pokemon hit harder on average.

**12. HP group. Under 50 Fragile, 50 to 89 Sturdy, 90 and over Tank. How many in each?**
```sql
SELECT Count(*), CASE WHEN HP < 50 THEN "Fragile" WHEN HP < 90 THEN "Sturdy" ELSE "Tank" END AS HP_group FROM pokemon GROUP BY HP_group;
```
Fragile 148. Sturdy 494. Tank 158.

## D. Filter with AND / OR

AND means both must be true. OR means either one is true. IN is a short way to write OR for the same column.

**13. Fire Pokemon with Speed over 90?**
```sql
SELECT Name, Type_1, Speed FROM pokemon WHERE Type_1 = "Fire" AND Speed > 90 ORDER BY Speed DESC;
```
16 rows. Talonflame 126, Infernape 108, Pyroar 106.

**14. Water or Electric, with Attack over 80?**
```sql
SELECT Name, Type_1, Attack FROM pokemon WHERE Type_1 IN ("Water", "Electric") AND Attack > 80 ORDER BY Type_1 ASC, Attack DESC;
```
54 rows.

**15. Legendary Pokemon from Generation 1?**
```sql
SELECT Name, Legendary, Generation FROM pokemon WHERE Legendary = "True" AND Generation = 1 ORDER BY Name ASC;
```
6 rows. Generation is a number, so I wrote Generation = 1, without quotes.

**16. Type_1 Grass and Type_2 Poison?**
```sql
SELECT Name, Type_1, Type_2 FROM pokemon WHERE Type_1 = "Grass" AND Type_2 = "Poison" ORDER BY Name ASC;
```
15 rows.

**17. Beginner friendly Pokemon. Total under 350 and not Legendary?**
```sql
SELECT Name AS beginner_friendly_pokemon, Total, Legendary FROM pokemon WHERE Total < 350 AND Legendary = "False" ORDER BY beginner_friendly_pokemon ASC;
```
240 rows, A to Z by name.

**18. HP over 100 or Defense over 100?**
```sql
SELECT Name, HP, Defense FROM pokemon WHERE HP > 100 OR Defense > 100 ORDER BY Name ASC;
```
177 rows. These are the tanks.

## Summary

18 questions. 20 SELECT statements. Q3 is 3 statements.
A is Q1 to Q4. B is Q5 to Q8. C is Q9 to Q12. D is Q13 to Q18.
Data is 800 Pokemon, 13 columns. The full CREATE TABLE and INSERTs are in the Khan Academy project, not in this file.

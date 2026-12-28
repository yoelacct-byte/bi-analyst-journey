-- Project: Data dig — Pokemon stats
-- Khan Academy, Intro to SQL, Lesson 2: More advanced SQL queries
-- Data set: Pokemon stats, 800 rows, 13 columns
-- Source: https://gist.github.com/pamelafox/26b9357c6120d3d0d27c2b90c950e8c6
-- The full CREATE TABLE and INSERT statements are in the Khan Academy project.
-- This file holds the 20 SELECT queries only.
-- See SQL_Pokemon_Data_Dig_Q_and_A.md for the questions, plain-words explanations, and answers.

-- A. Average, max, and min values in the data

-- Q1. Average, highest, and lowest Total
SELECT AVG(Total), MAX(Total), MIN(Total) FROM pokemon;

-- Q2. Average HP, Attack, Defense, Sp_Atk, Sp_Def and Speed
SELECT AVG(HP), AVG(Attack), AVG(Defense), AVG(Sp_Atk), AVG(Sp_Def), AVG(Speed) FROM pokemon;

-- Q3. Fastest, highest HP, highest Attack
SELECT name, Speed FROM pokemon ORDER BY Speed DESC LIMIT 1;
SELECT name, HP FROM pokemon ORDER BY HP DESC LIMIT 1;
SELECT name, Attack FROM pokemon ORDER BY Attack DESC LIMIT 1;

-- Q4. Average Total, Legendary vs non-Legendary
SELECT Legendary, COUNT(*), AVG(Total) FROM pokemon GROUP BY Legendary ORDER BY AVG(Total) DESC;

-- B. Those numbers per category, using HAVING

-- Q5. Average Total per Type_1, over 450
SELECT Type_1, AVG(Total) FROM pokemon GROUP BY Type_1 HAVING AVG(Total) > 450 ORDER BY AVG(Total) DESC;

-- Q6. Count per Type_1, over 30
SELECT Type_1, Count(*) FROM pokemon GROUP BY Type_1 HAVING Count(*) > 30 ORDER BY Count(*) DESC;

-- Q7. Average Speed per Generation, over 70
SELECT Generation, AVG(Speed) FROM pokemon GROUP BY Generation HAVING AVG(Speed) > 70 ORDER BY AVG(Speed) DESC;

-- Q8. Average Attack per Type_1, over 80
SELECT Type_1, AVG(Attack) FROM pokemon GROUP BY Type_1 HAVING AVG(Attack) > 80 ORDER BY AVG(Attack) DESC;

-- C. Group the data into values that don't exist yet, using CASE

-- Q9. Strength group from Total
SELECT COUNT(*), CASE WHEN Total < 300 THEN "Beginner" WHEN Total < 500 THEN "Mid" WHEN Total < 600 THEN "Strong" ELSE "Elite" END AS strength_group FROM pokemon GROUP BY strength_group;

-- Q10. Role from Attack vs Defense
SELECT COUNT(*), CASE WHEN Attack > Defense THEN "Attacker" WHEN Defense > Attack THEN "Defender" ELSE "Balanced" END AS role FROM pokemon GROUP BY role;

-- Q11. Speed group, average Attack in each group
SELECT AVG(Attack), CASE WHEN Speed < 50 THEN "Slow" WHEN Speed < 90 THEN "Medium" ELSE "Fast" END AS speed_group FROM pokemon GROUP BY speed_group;

-- Q12. HP group
SELECT Count(*), CASE WHEN HP < 50 THEN "Fragile" WHEN HP < 90 THEN "Sturdy" ELSE "Tank" END AS HP_group FROM pokemon GROUP BY HP_group;

-- D. Interesting ways to filter the data, using AND / OR

-- Q13. Fire Pokemon with Speed over 90
SELECT Name, Type_1, Speed FROM pokemon WHERE Type_1 = "Fire" AND Speed > 90 ORDER BY Speed DESC;

-- Q14. Water OR Electric, Attack over 80
SELECT Name, Type_1, Attack FROM pokemon WHERE Type_1 IN ("Water", "Electric") AND Attack > 80 ORDER BY Type_1 ASC, Attack DESC;

-- Q15. Legendary Pokemon from Generation 1
SELECT Name, Legendary, Generation FROM pokemon WHERE Legendary = "True" AND Generation = 1 ORDER BY Name ASC;

-- Q16. Type_1 Grass AND Type_2 Poison
SELECT Name, Type_1, Type_2 FROM pokemon WHERE Type_1 = "Grass" AND Type_2 = "Poison" ORDER BY Name ASC;

-- Q17. Beginner-friendly Pokemon: Total under 350, not Legendary
SELECT Name AS beginner_friendly_pokemon, Total, Legendary FROM pokemon WHERE Total < 350 AND Legendary = "False" ORDER BY beginner_friendly_pokemon ASC;

-- Q18. HP over 100 OR Defense over 100
SELECT Name, HP, Defense FROM pokemon WHERE HP > 100 OR Defense > 100 ORDER BY Name ASC;

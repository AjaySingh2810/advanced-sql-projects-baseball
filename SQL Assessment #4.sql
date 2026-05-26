SELECT * FROM players;


-- a) Which players have the same birthday?

WITH cte AS (SELECT CAST(CONCAT(birthYear,'-',birthMonth,'-',birthDay) AS DATE) AS dob, nameGiven
			 FROM players)
             
SELECT dob, GROUP_CONCAT(nameGiven)
FROM cte
WHERE YEAR(dob) BETWEEN 1980 AND 1990
GROUP BY dob
ORDER BY dob;             

-- b) Create a summary table that shows for each team, what percent of players bat right, left and both.

WITH cte1 AS (SELECT s.teamID, bats, COUNT(bats) AS count_sep, 
								SUM(COUNT(bats)) OVER( PARTITION BY teamID) AS total_players
				FROM players p 
				JOIN salaries s
				ON p.playerID  = s.playerID
				GROUP BY s.teamID, bats)
                
SELECT teamID, bats, count_sep, ROUND((count_sep/total_players)*100, 2) AS percentage
FROM cte1;

-- c) How have average height and weight at debut game changed over the years, and what's the decade-over-decade difference?

SELECT FLOOR(YEAR(debut)/10)*10 AS debut_year, ROUND(AVG(weight)) AS avg_weight, ROUND(AVG(height)) AS avg_height,
			ROUND(AVG(weight)) - LAG(ROUND(AVG(weight))) OVER( ORDER BY FLOOR(YEAR(debut)/10)*10 ) AS weight_diff,
            ROUND(AVG(height)) - LAG(ROUND(AVG(height))) OVER( ORDER BY FLOOR(YEAR(debut)/10)*10 ) AS hight_diff
FROM players                
WHERE FLOOR(YEAR(debut)/10)*10   IS NOT NULL
GROUP BY  FLOOR(YEAR(debut)/10)*10
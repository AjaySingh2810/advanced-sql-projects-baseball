SELECT * FROM salaries;

-- a) Return the top 20% of teams in terms of average annual spending

WITH cte1 AS    (SELECT yearID, teamID, SUM(salary) AS total_salary
				FROM salaries
				GROUP BY teamID,yearID 
                ORDER BY teamID,yearID),
                
cte2 AS 		(SELECT teamID, AVG(total_salary),
				NTILE(5) OVER (ORDER BY AVG(total_salary) DESC) AS top_20
				FROM cte1
				GROUP BY  teamID)
SELECT *
FROM cte2
WHERE top_20 = 1;                

-- b) For each team, show the cumulative sum of spending over the years

WITH cte3 AS (SELECT yearID, teamID, SUM(salary) AS sum_salary
				FROM salaries
				GROUP BY yearID, teamID
                ORDER BY teamID, yearID)
                
SELECT yearID, teamID, sum_salary,
				SUM(sum_salary) OVER(PARTITION BY teamID ORDER BY yearID) AS cum_sum
FROM cte3;

-- c) Return the first year that each team's cumulative spending surpassed 1 billion

WITH cte3 AS (SELECT yearID, teamID, SUM(salary) AS sum_salary
				FROM salaries
				GROUP BY yearID, teamID
                ORDER BY teamID, yearID),
                
cte4 AS 		(SELECT yearID, teamID, sum_salary,
								SUM(sum_salary) OVER(PARTITION BY teamID ORDER BY yearID) AS cum_sum
				FROM cte3),

cte5 AS 		(SELECT yearID, teamID, sum_salary, cum_sum,
							ROW_NUMBER() OVER( PARTITION BY teamID ORDER BY yearID) AS row_num
				FROM cte4                 
				WHERE cum_sum >= 1000000000)
SELECT *
FROM cte5
WHERE row_num = 1;               
                
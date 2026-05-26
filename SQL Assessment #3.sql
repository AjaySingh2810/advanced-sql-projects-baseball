SELECT * FROM players;
SELECT * FROM salaries;
-- a) For each player, calculate their age at their first (debut) game, their last game, and their career length (all in years). Sort from longest career to shortest career.

	WITH cte1 AS (SELECT nameGiven, CAST(CONCAT(birthYear,'-',birthMonth,'-',birthDay) AS DATE) AS b_year, debut  AS d_year, finalGame
					FROM players)
SELECT nameGiven, TIMESTAMPDIFF(YEAR, b_year,d_year) AS age_first_game,
				 TIMESTAMPDIFF(YEAR, b_year, finalGame) AS age_last_game,
                 TIMESTAMPDIFF(YEAR, d_year, finalGame) AS career_length
FROM cte1                    
ORDER BY career_length DESC;

-- b) What team did each player play on for their starting and ending years?
  
SELECT  p.nameGiven, s.yearID, s.teamID, e.yearID, e.teamID
				FROM players p
				JOIN salaries s ON p.playerID = s.playerID AND YEAR(p.debut) = s.yearID
                JOIN salaries e ON p.playerID = e.playerID AND YEAR(p.finalGame) = e.yearID;

-- c) How many players started and ended on the same team and also played for over a decade?

SELECT  p.playerID, p.nameGiven, s.yearID AS start_year, s.teamID AS start_team, e.yearID AS end_year, e.teamID AS last_team
				FROM players p
				JOIN salaries s ON p.playerID = s.playerID AND YEAR(p.debut) = s.yearID
                JOIN salaries e ON p.playerID = e.playerID AND YEAR(p.finalGame) = e.yearID
                WHERE s.teamID = e.teamID AND e.yearID - s.yearID > 10;

	
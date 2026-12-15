/**************************************/
/***** Max Painton SQL Final Project ****/
/**************************************/

/*
European Soccer Analysis
MAIN QUESTION:
Does playing at home give European soccer teams
a competitive advantage?
Dataset: European Soccer Database (2008–2016)
Database: euro_soccer.sqlite
*/


/***** Query 1 *****/
-- Which 10 teams have the most home victories?

SELECT
    t.team_long_name AS Team,
    COUNT(*) AS Home_Wins
FROM Match AS m
JOIN Team t
ON m.home_team_api_id = t.team_api_id
WHERE m.home_team_goal > m.away_team_goal
GROUP BY t.team_long_name
ORDER BY Home_Wins DESC;


/***** Query 2 *****/
--  Leagues with above-average goals 
SELECT
    l.name AS League,
    ROUND(AVG(m.home_team_goal + m.away_team_goal), 2) AS Avg_Goals
FROM Match m
JOIN League l
ON m.league_id = l.id
GROUP BY l.id, l.name
HAVING AVG(m.home_team_goal + m.away_team_goal) > (
SELECT AVG(home_team_goal + away_team_goal)
    FROM Match
)
ORDER BY Avg_Goals DESC;




/***** Query 3 *****/
-- Total matches played in each country

SELECT c.name AS Country,
COUNT(*) AS Total_Matches
FROM Match m
JOIN League l
ON m.league_id = l.id
JOIN Country c
ON l.country_id = c.id
GROUP BY c.name
ORDER BY Total_Matches DESC;


/***** Query 4 *****/
-- Percentage of matches won by home teams

SELECT
COUNT(CASE WHEN home_team_goal > away_team_goal THEN 1 END) AS Home_Wins,
COUNT(*) AS Total_Matches,
ROUND(COUNT(CASE WHEN home_team_goal > away_team_goal THEN 1 END) * 100.0 / COUNT(*), 2) AS Home_Win_Percentage
FROM Match;


/***** Query 5 *****/
-- Compare average home and away goals

SELECT 'Home' AS Location,
ROUND(AVG(home_team_goal), 2) AS Avg_Goals_Scored
FROM Match
UNION ALL
SELECT
'Away' AS Location,
ROUND(AVG(away_team_goal), 2) AS Avg_Goals_Scored
FROM Match;

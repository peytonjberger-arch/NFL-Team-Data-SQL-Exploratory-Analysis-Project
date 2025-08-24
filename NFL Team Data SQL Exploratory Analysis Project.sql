-- NFL Team Data SQL Exploratory Analysis Project

-- https://www.kaggle.com/datasets/nickcantalupa/nfl-team-data-2003-2023

-- The purpose of this project is to apply SQL-based exploratory analysis to 20 years of NFL team performance data (2003–2023) 
-- in order to identify historical trends, evaluate key success factors, 
-- and demonstrate practical data querying and analytical skills relevant to football operations and sports data analysis. 
-- Data was already cleaned so there was no need to clean anything. 

-- Simple look at the database
SELECT *
FROM team_stats_2003_2023;

-- Q1: Which team had the highest average win/loss percentage across the entire period (2003–2023)?
SELECT team, AVG(win_loss_perc) as avg_wins
FROM team_stats_2003_2023
GROUP BY team
ORDER BY avg_wins DESC
LIMIT 1;
-- No surprise it's the Patriots with ~ 0.749 wins.


-- Q2: Which season had the highest combined total points scored across all teams?
SELECT year, SUM(points) AS total_points
FROM team_stats_2003_2023
GROUP BY year
ORDER BY total_points DESC
LIMIT 1;
-- Not too surprising more points were scored in the more recent season.


-- Q3: Which team had the biggest single-season point differential and in what year as it?
SELECT year, team, MAX(points_diff) AS max_diff
FROM team_stats_2003_2023
GROUP BY year, team
ORDER BY max_diff DESC
LIMIT 1;
-- No surprise it's the 16-0 New England Patriots!


-- Q4: What trends exist in average turnovers per team over time?
SELECT year, AVG(turnover_pct) AS avg_turnovers
FROM team_stats_2003_2023
GROUP BY year
ORDER BY year;
-- Interesting to see the average number of turnovers per season have gone down over time.


-- Q5: Is there a relationship between score_pct (percentage of drives ending in a score) and win/loss percentage?
SELECT team, year, score_pct, win_loss_perc
FROM team_stats_2003_2023
ORDER BY score_pct DESC;
-- Yes, teams a higher score_pct likely correlates with a better win/loss percentage.


-- Q6: Which teams improved their win/loss percentage the most compared with the previous season?
SELECT t1.team, t1.year,
(t1.win_loss_perc - t0.win_loss_perc) AS diff
FROM team_stats_2003_2023 t1
JOIN team_stats_2003_2023 t0
	ON t1.team=t0.team AND t1.year=t0.year+1
ORDER BY diff DESC;
-- The 2004 Steelers went 15-1 (0.938) after finishing 2003 with a 6-10 (.375) record.


-- Q7: Which 5 teams consistently had the highest average passing yards per attempt (pass_net_yds_per_att)?
SELECT team, AVG(pass_net_yds_per_att) AS avg_pypa
FROM team_stats_2003_2023
GROUP BY team
ORDER BY avg_pypa DESC
LIMIT 5;
-- Patriots, Chargers, Saints, and Colts all had HOF QBs in likely pass first offenses.


-- Q8:Which team scored the most points in a single season between 2003–2023?
SELECT year, team, points
FROM team_stats_2003_2023
ORDER BY points DESC;
-- The 2007 Patriots scored 589 points!


-- Q9: Which season had the highest average total yards per game across the league?
SELECT year, AVG(total_yards/g) AS avg_yards
FROM team_stats_2003_2023
GROUP BY year
ORDER BY avg_yards DESC
LIMIT 1;
-- You would expect a more recent year so 2015 makes sense.


-- Q10: Which 5 teams averaged the lowest points per game across all seasons from 2003–2023 and what were their win/loss percentage?
SELECT year, team, win_loss_perc, AVG(points/g) AS ppg
FROM team_stats_2003_2023
GROUP BY year, team, win_loss_perc
ORDER BY ppg ASC
LIMIT 5;
-- Not surprising teams with very low win percentages did not score many points per game.
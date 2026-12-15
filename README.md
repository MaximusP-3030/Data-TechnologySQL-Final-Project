# Data-TechnologySQL-Final-Project
This is my second data analytics project. I will be using SQL to answer the key question: " Does playing at home give European soccer teams a competitive advantage? " 

## About This Project

For my SQL final project, I chose the European Soccer Database from Kaggle. I wanted to investigate whether playing at home gives soccer teams a competitive advantage.

My main research question was:

**Does playing at home give European soccer teams an advantage, and how does that advantage vary across teams and leagues?**

I used SQL and SQLite to explore match results, compare home and away team performance, and identify trends across European soccer leagues.

## Data Source

I downloaded the European Soccer Database from Kaggle:

[European Soccer Database – Kaggle](https://www.kaggle.com/datasets/hugomathien/soccer)

The database contains information about European soccer from the 2008/09 through 2015/16 seasons.

It contains seven tables:

- Country
- League
- Match
- Player
- Player_Attributes
- Team
- Team_Attributes

The database contains approximately 222,796 records across these tables.

## Database Structure and Relationships

The database contains several related tables that allow information about teams, leagues, countries, players, and matches to be analyzed together.

Some of the main relationships include:

- `Country.id` connects to `League.country_id`.
- `League.id` connects to `Match.league_id`.
- `Team.team_api_id` connects to `Match.home_team_api_id` and `Match.away_team_api_id`.
- `Player.player_api_id` connects to `Player_Attributes.player_api_id`.
- `Team.team_api_id` connects to `Team_Attributes.team_api_id`.

I mainly used the `Match`, `League`, `Country`, and `Team` tables for my analysis.

## Tools Used

- SQLite
- DBeaver
- SQL
- Kaggle

## Data Integrity

Before analyzing the data, I reviewed the database and its tables.

**Data quality checks to document:**

- Duplicate records: [Add your result here.]
- Missing values: [Add your result here.]
- Total records: Approximately 222,796 across seven tables.

I used these checks to understand the quality and completeness of the data before drawing conclusions.

## SQL Queries and Analysis

I created five SQL queries to investigate home-field advantage and explore differences between teams and leagues.

### Query 1: Top 10 Teams by Home Victories

This query joins the `Match` and `Team` tables to identify the ten teams with the most home victories.

I used `WHERE` to include only matches where the home team scored more goals than the away team. I then used `GROUP BY`, `COUNT()`, and `ORDER BY` to calculate and rank home victories.

**Results:**

FC Barcelona had the most home victories with 131, followed by Real Madrid CF with 129 and Celtic with 120.

This shows that some teams were particularly successful when playing at home during the seasons included in the dataset.

### Query 2: Leagues with Above-Average Goals

This query uses a subquery to calculate the overall average goals scored across all matches.

I compared that overall average with the average goals scored in each individual league. I used `HAVING` to display only leagues with an average above the overall average.

This query demonstrates the use of a subquery, `JOIN`, `GROUP BY`, `AVG()`, and `HAVING`.

**Results:**

[Add the qualifying leagues and their average goals after running the updated query.]

### Query 3: Total Matches Played in Each Country

This query joins the `Match`, `League`, and `Country` tables to count the number of matches played in each country.

I used multiple `INNER JOIN` statements to connect the tables, then used `GROUP BY` and `COUNT()` to calculate the total matches for each country.

**Results:**

Spain, France, and England each had 3,040 matches, making them the countries with the most matches in the dataset.

Switzerland had the fewest matches, with 1,422.

### Query 4: Percentage of Matches Won by Home Teams

This query calculates how many matches were won by home teams and what percentage of all matches those victories represent.

I used a `CASE` statement inside `COUNT()` to count only home victories. I then calculated the percentage using the total number of matches.

**Results:**

- Total matches: 25,979
- Home victories: 11,917
- Home win percentage: 45.87%

This suggests that home teams won a substantial portion of matches, providing evidence of a possible home-field advantage.

### Query 5: Average Goals Scored at Home vs. Away

This query compares the average number of goals scored by home teams and away teams.

I used `UNION ALL` to combine the results of two separate queries into one result.

**Results:**

| Location | Average Goals Scored |
|---|---:|
| Home | 1.54 |
| Away | 1.16 |

Home teams scored an average of 1.54 goals per match, compared with 1.16 goals for away teams.

This means home teams scored approximately 0.38 more goals per match than away teams.

## Overall Findings and Conclusion

My analysis found several interesting patterns in the European Soccer Database.

The strongest evidence of home-field advantage came from comparing average goals scored by home and away teams. Home teams averaged 1.54 goals per match, while away teams averaged 1.16.

I also found that home teams won 45.87% of all matches. Additionally, the top ten teams by home victories included several well-known European clubs, such as FC Barcelona, Real Madrid, Manchester United, and Bayern Munich.

Overall, the results suggest that playing at home was associated with better scoring performance in this dataset.

However, these results do not prove that playing at home directly causes a team to perform better. Other factors, such as team strength and league differences, could also influence match outcomes.

## SQL Skills Demonstrated

Throughout this project, I practiced several SQL skills, including:

- `SELECT` and `FROM`
- `WHERE` and `HAVING`
- `ORDER BY` and `LIMIT`
- `GROUP BY`
- `INNER JOIN` with multiple tables
- Aggregate functions such as `COUNT()` and `AVG()`
- `CASE` statements
- Subqueries
- `UNION ALL`
- Mathematical calculations and rounding

This project helped me practice using SQL to organize, combine, filter, and analyze data to answer a real-world question.

## Project Files

My GitHub repository will contain:

- `README.md` – Project description, SQL analysis, and findings.
- `euro_soccer.sqlite` – SQLite database.
- SQL script – Contains the five queries used for the project.

# SQL Joins Project

A beginner-friendly SQL Server project that practices JOINs, UNION, aggregation and subqueries on a movies database.

## Database

Database name: joins

| Table | Description | Primary Key |
|---|---|---|
| movies | Movie title and budget | movie_id |
| credits | Cast and crew information for each movie | credit_id |
| ratings | User ratings for movies | (user_id, movie_id) |

Relationships
- One movie has many credits (credits.movie_id → movies.movie_id).
- One movie has many ratings (ratings.movie_id → movies.movie_id).

## Project Files

| File | Description |
|---|---|
| joins_project.sql | Table creation, data insertion, and solutions for all 15 questions |
| joins_task.pdf | Screenshots of the results with short explanations |
| data/ | CSV files used to load the tables |

## How to Run

1. Open SQL Server Management Studio (SSMS).
2. Create the database and tables using Part 1 of joins_project.sql.
3. Import the three CSV files using Tasks → Import Flat File into staging tables.
4. Copy the data into the final tables using Part 2 of the script.
5. Run the queries in Part 3 one by one.

## Questions Covered

| # | Task | Technique |
|---|---|---|
| 1 | Movie IDs in ratings | DISTINCT |
| 2 | Titles with ratings | INNER JOIN |
| 3 | Title and budget of rated movies | INNER JOIN + DISTINCT |
| 4 | Movies in both Movies and Credits | INNER JOIN |
| 5 | All movies with ratings | LEFT JOIN |
| 6 | Movies with no ratings | LEFT JOIN + IS NULL |
| 7 | Average rating per movie | LEFT JOIN + GROUP BY + AVG |
| 8 | All movie IDs, matched where possible | FULL JOIN |
| 9 | Movies missing from one table | LEFT JOIN / FULL JOIN + IS NULL |
| 10 | Movie IDs without duplicates | UNION |
| 11 | Movie IDs with duplicates | UNION ALL |
| 12 | Titles and user IDs in one column | UNION ALL + CAST |
| 13 | Movies rated by more than 10 users | GROUP BY + HAVING |
| 14 | Movies above the overall average | Subquery + HAVING |
| 15 | Movies in Credits with no ratings | IN / NOT IN |

## Key Learnings

- INNER JOIN returns only matching rows.
- LEFT JOIN keeps all rows from the left table, even without a match.
- FULL JOIN keeps all rows from both tables.
- LEFT JOIN + IS NULL finds rows with no match.
- JOIN adds columns side by side, while UNION stacks rows.
- WHERE filters rows before grouping, HAVING filters after grouping.
- Subqueries can calculate a value to compare against.
- Empty results can be correct (Q6, Q9, Q13, Q15), because every movie in the data has ratings.

## Tools

- SQL Server (SSMS)

## Author

Reem

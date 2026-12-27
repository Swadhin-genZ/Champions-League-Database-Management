# AIUB Champions League Management System

An Oracle database for running a university football tournament: teams, players, matches, referees, commentators and volunteers. It covers the full path from a written case study to an ER diagram, normalisation to third normal form, 19 tables, sample data, 13 queries and a Java program that reads the database through JDBC.



https://github.com/user-attachments/assets/e69d55a7-5485-45b1-ade8-2722429f2b71



<p align="center"><img src="docs/er-diagram.png" alt="ER diagram" width="560"></p>

## What is inside

| File | Content |
| --- | --- |
| `sql/01_schema.sql` | 19 tables with primary and foreign keys |
| `sql/02_data.sql` | 178 rows of sample data |
| `sql/03_queries.sql` | 13 queries and views, grouped by technique |
| `sql/00_drop.sql` | removes everything so you can start again |
| `java/JdbcConnect.java` | connects with JDBC and prints the players |
| `docs/design-and-normalization.pdf` | case study, ER diagrams, UNF to 3NF for every relation |

## Tables

- **Main entities:** `match_info`, `team_info`, `player_info`, `commentator_info`, `referee_info`, `volunteer_info`, `address`
- **Values that can repeat:** five `*_phone_number` tables, `player_position`, `commentary_language`
- **Many-to-many links with a match:** `team_match_info`, `player_match_info`, `commentator_match_info`, `referee_match_info`, `volunteer_match_info`

## Queries covered

Simple select, single-row function, group function, single-row subquery, multiple-row subquery, equijoin, non-equijoin, outer join, self join, simple view and complex view.

Example: goals per match, including players who have not played yet.

```sql
SELECT p.full_name, p.email_id, m.match_id, m.scored_goal
FROM player_info p
LEFT JOIN player_match_info m ON p.player_id = m.player_id;
```

## Run it

You need Oracle Database (the free XE edition is enough) and, for the Java part, a JDK and Oracle's `ojdbc` driver.

```sql
-- in SQL*Plus or SQL Developer, from the project folder
@sql/01_schema.sql
@sql/02_data.sql
@sql/03_queries.sql
```

Then the Java program. The password comes from an environment variable, so it is never saved in the code:

```bash
export DB_USER=your_user
export DB_PASSWORD=your_password
javac java/JdbcConnect.java
java -cp java:ojdbc8.jar JdbcConnect      # on Windows use ; instead of :
```

## Notes

- The original project ran in Oracle and was submitted as screenshots. The SQL here was typed out from that report so anyone can run it. Small spelling mistakes in names were corrected and one match result that did not agree between two tables was fixed.
- People, emails and phone numbers in the sample data are made up.

## Team

Group project for the database course, American International University-Bangladesh.

- **Md. Rashedul Islam Shadhin** (team lead and developer)
- Peash Mahmud
- Aninda Lahiri Utsaw
- Sayem Mahmud

-- AIUB Champions League Management System
-- 3. Queries, grouped by technique

-- Q1  Simple query: every registered player
SELECT * FROM player_info;

-- Q2  Single-row function: team and club names in capitals
SELECT UPPER(team_name) AS "Team Name", UPPER(club_name) AS "Club Name"
FROM team_info;

-- Q3  Group function: number of volunteers
SELECT COUNT(volunteer_id) AS "Total Volunteers"
FROM volunteer_info;

-- Q4  Single-row subquery: players in Sevilla FC
SELECT * FROM player_info
WHERE team_id = (SELECT team_id FROM team_info WHERE club_name = 'Sevilla FC');

-- Q5  Single-row subquery: phone numbers of the player called Sabbir
SELECT phone_number FROM player_phone_number
WHERE player_id = (SELECT player_id FROM player_info WHERE jersey_name = 'Sabbir');

-- Q6  Multiple-row subquery: players who played at least one match
SELECT * FROM player_info
WHERE player_id = ANY (SELECT player_id FROM player_match_info);

-- Q7  Multiple-row subquery: players who play as AMF or CF
SELECT jersey_name, email_id FROM player_info
WHERE player_id = ANY (SELECT player_id FROM player_position
                       WHERE position = 'AMF' OR position = 'CF');

-- Q8  Equijoin: each player with their team
SELECT p.full_name, t.team_name
FROM player_info p, team_info t
WHERE p.team_id = t.team_id;

-- Q9  Non-equijoin: every possible match between two teams
SELECT a.club_name || ' vs ' || b.club_name AS possible_match
FROM team_info a, team_info b
WHERE a.team_id <> b.team_id;

-- Q10 Outer join: goals per match, including players who have not played
SELECT p.full_name, p.email_id, m.match_id, m.scored_goal
FROM player_info p
LEFT JOIN player_match_info m ON p.player_id = m.player_id;

-- Q11 Self join: players who are in the same team
SELECT a.jersey_name || ' and ' || b.jersey_name || ' are in the same team' AS partners
FROM player_info a, player_info b
WHERE a.team_id = b.team_id AND a.player_id <> b.player_id;

-- Q12 Simple view: public player details
CREATE VIEW players_details AS
SELECT player_id, full_name, jersey_name FROM player_info;

SELECT * FROM players_details;

-- Q13 Complex view: players of the team CS RANGERS
CREATE VIEW players_of_cs_rangers AS
SELECT p.player_id, p.full_name, p.jersey_name, t.team_name
FROM player_info p, team_info t
WHERE p.team_id = t.team_id AND t.team_name = 'CS RANGERS';

SELECT * FROM players_of_cs_rangers;

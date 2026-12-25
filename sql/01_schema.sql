-- AIUB Champions League Management System
-- 1. Tables: 19 tables in third normal form (Oracle SQL)

-- One row per address (used by commentators and referees)
CREATE TABLE address (
    address_id VARCHAR2(10) PRIMARY KEY,
    village VARCHAR2(25),
    district VARCHAR2(15),
    post_code VARCHAR2(10)
);

-- Matches
CREATE TABLE match_info (
    match_id VARCHAR2(10) PRIMARY KEY,
    venue VARCHAR2(25),
    match_date DATE,
    match_time VARCHAR2(10),
    score VARCHAR2(5),
    winner VARCHAR2(25),
    mvp_player VARCHAR2(25)
);

-- Teams
CREATE TABLE team_info (
    team_id NUMBER(10) PRIMARY KEY,
    team_name VARCHAR2(25),
    email_id VARCHAR2(40),
    club_name VARCHAR2(20)
);

-- Players, each in one team
CREATE TABLE player_info (
    player_id NUMBER(10) PRIMARY KEY,
    full_name VARCHAR2(30),
    jersey_name VARCHAR2(10),
    email_id VARCHAR2(40),
    team_id NUMBER(10),
    CONSTRAINT player_fk FOREIGN KEY (team_id) REFERENCES team_info(team_id)
);

-- Commentators
CREATE TABLE commentator_info (
    commentator_id NUMBER(10) PRIMARY KEY,
    commentator_name VARCHAR2(25),
    address_id VARCHAR2(10),
    CONSTRAINT commentator_address_fk FOREIGN KEY (address_id) REFERENCES address(address_id)
);

-- Referees
CREATE TABLE referee_info (
    referee_id NUMBER(10) PRIMARY KEY,
    referee_name VARCHAR2(25),
    email_id VARCHAR2(40),
    address_id VARCHAR2(10),
    CONSTRAINT referee_fk FOREIGN KEY (address_id) REFERENCES address(address_id)
);

-- Volunteers
CREATE TABLE volunteer_info (
    volunteer_id NUMBER(10) PRIMARY KEY,
    volunteer_name VARCHAR2(25),
    email_id VARCHAR2(40),
    vocation VARCHAR2(20)
);

-- Phone numbers of a player (multi-valued attribute)
CREATE TABLE player_phone_number (
    phone_number VARCHAR2(15) PRIMARY KEY,
    player_id NUMBER(10),
    CONSTRAINT player_phn_fk FOREIGN KEY (player_id) REFERENCES player_info(player_id)
);

-- Phone numbers of a team (multi-valued attribute)
CREATE TABLE team_phone_number (
    phone_number VARCHAR2(15) PRIMARY KEY,
    team_id NUMBER(10),
    CONSTRAINT team_phn_fk FOREIGN KEY (team_id) REFERENCES team_info(team_id)
);

-- Phone numbers of a commentator (multi-valued attribute)
CREATE TABLE commentator_phone_number (
    phone_number VARCHAR2(15) PRIMARY KEY,
    commentator_id NUMBER(10),
    CONSTRAINT commentator_phn_fk FOREIGN KEY (commentator_id) REFERENCES commentator_info(commentator_id)
);

-- Phone numbers of a referee (multi-valued attribute)
CREATE TABLE referee_phone_number (
    phone_number VARCHAR2(15) PRIMARY KEY,
    referee_id NUMBER(10),
    CONSTRAINT referee_phn_fk FOREIGN KEY (referee_id) REFERENCES referee_info(referee_id)
);

-- Phone numbers of a volunteer (multi-valued attribute)
CREATE TABLE volunteer_phone_number (
    phone_number VARCHAR2(15) PRIMARY KEY,
    volunteer_id NUMBER(10),
    CONSTRAINT volunteer_phn_fk FOREIGN KEY (volunteer_id) REFERENCES volunteer_info(volunteer_id)
);

-- Positions a player can play
CREATE TABLE player_position (
    position VARCHAR2(10),
    player_id NUMBER(10),
    CONSTRAINT player_position_pk PRIMARY KEY (position, player_id),
    CONSTRAINT player_position_fk FOREIGN KEY (player_id) REFERENCES player_info(player_id)
);

-- Languages a commentator speaks
CREATE TABLE commentary_language (
    commentator_id NUMBER(10),
    language VARCHAR2(10),
    CONSTRAINT comm_lang_pk PRIMARY KEY (commentator_id, language),
    CONSTRAINT comm_lang_fk FOREIGN KEY (commentator_id) REFERENCES commentator_info(commentator_id)
);

-- Which players took part in which match
CREATE TABLE player_match_info (
    player_id NUMBER(10),
    match_id VARCHAR2(10),
    scored_goal NUMBER(5),
    CONSTRAINT player_match_pk PRIMARY KEY (player_id, match_id),
    CONSTRAINT player_match_fk FOREIGN KEY (player_id) REFERENCES player_info(player_id),
    CONSTRAINT match_player_fk FOREIGN KEY (match_id) REFERENCES match_info(match_id)
);

-- Which teams took part in which match
CREATE TABLE team_match_info (
    team_id NUMBER(10),
    match_id VARCHAR2(10),
    scored_goal NUMBER(5),
    conceded_goal NUMBER(5),
    CONSTRAINT team_match_pk PRIMARY KEY (team_id, match_id),
    CONSTRAINT team_match_fk FOREIGN KEY (team_id) REFERENCES team_info(team_id),
    CONSTRAINT match_team_fk FOREIGN KEY (match_id) REFERENCES match_info(match_id)
);

-- Which commentators took part in which match
CREATE TABLE commentator_match_info (
    commentator_id NUMBER(10),
    match_id VARCHAR2(10),
    CONSTRAINT commentator_match_pk PRIMARY KEY (commentator_id, match_id),
    CONSTRAINT commentator_match_fk FOREIGN KEY (commentator_id) REFERENCES commentator_info(commentator_id),
    CONSTRAINT match_commentator_fk FOREIGN KEY (match_id) REFERENCES match_info(match_id)
);

-- Which referees took part in which match
CREATE TABLE referee_match_info (
    referee_id NUMBER(10),
    match_id VARCHAR2(10),
    CONSTRAINT referee_match_pk PRIMARY KEY (referee_id, match_id),
    CONSTRAINT referee_match_fk FOREIGN KEY (referee_id) REFERENCES referee_info(referee_id),
    CONSTRAINT match_referee_fk FOREIGN KEY (match_id) REFERENCES match_info(match_id)
);

-- Which volunteers took part in which match
CREATE TABLE volunteer_match_info (
    volunteer_id NUMBER(10),
    match_id VARCHAR2(10),
    CONSTRAINT volunteer_match_pk PRIMARY KEY (volunteer_id, match_id),
    CONSTRAINT volunteer_match_fk FOREIGN KEY (volunteer_id) REFERENCES volunteer_info(volunteer_id),
    CONSTRAINT match_volunteer_fk FOREIGN KEY (match_id) REFERENCES match_info(match_id)
);


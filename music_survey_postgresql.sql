-- PostgreSQL setup. Run once in your chosen database.
-- Survey timestamps are Detroit local time. Blank answers are SQL NULLs.
-- This file contains optional dates of birth collected for age grouping.

BEGIN;
SET LOCAL standard_conforming_strings = on;

CREATE SCHEMA music_survey;

CREATE TABLE music_survey.people (
    "people_ID" text PRIMARY KEY CHECK ("people_ID" ~ '^[0-9]{3,}$'),
    submitted_at timestamp without time zone NOT NULL,
    primary_platform text,
    date_of_birth date,
    is_college_student boolean NOT NULL,
    major text,
    year_in_school text
);

CREATE TABLE music_survey.genres (
    genre_id smallint PRIMARY KEY,
    genre_name text NOT NULL UNIQUE
);

CREATE TABLE music_survey.listening_habits (
    "people_ID" text REFERENCES music_survey.people ("people_ID"),
    genre_id smallint REFERENCES music_survey.genres (genre_id),
    frequency text NOT NULL CHECK (frequency IN ('Often', 'Sometimes', 'Rarely or never', 'Not familiar')),
    PRIMARY KEY ("people_ID", genre_id)
);

INSERT INTO music_survey.people ("people_ID", submitted_at, primary_platform, date_of_birth, is_college_student, major, year_in_school) VALUES
    ('001', TIMESTAMP '2026-11-22 18:48:19', 'Spotify', DATE '2004-06-09', TRUE, 'Marketing', 'Fourth year (senior)'),
    ('002', TIMESTAMP '2026-11-22 18:49:53', 'Apple Music', DATE '2005-10-27', TRUE, 'Biology', 'Fourth year (senior)'),
    ('003', TIMESTAMP '2026-11-22 18:50:24', 'Apple Music', DATE '2006-11-18', TRUE, 'Architecture ', 'Third year (junior)'),
    ('004', TIMESTAMP '2026-11-22 18:51:48', 'Apple Music', DATE '2004-04-12', TRUE, 'Finance ', 'Second year (sophomore)'),
    ('005', TIMESTAMP '2026-11-22 18:52:12', 'BPM Supreme ', DATE '2006-04-21', TRUE, 'MIS', 'Third year (junior)'),
    ('006', TIMESTAMP '2026-11-22 18:55:22', 'SoundCloud', NULL, TRUE, 'Supply chain', 'Third year (junior)'),
    ('007', TIMESTAMP '2026-11-22 19:02:15', 'Spotify', DATE '2007-12-29', TRUE, 'Accounting ', 'First year (freshman)'),
    ('008', TIMESTAMP '2026-11-22 19:23:27', 'Spotify', DATE '2006-06-17', TRUE, 'Accounting ', 'Third year (junior)'),
    ('009', TIMESTAMP '2026-11-22 19:34:05', 'Apple Music', DATE '2007-01-08', TRUE, 'Biological Sciences', 'Second year (sophomore)'),
    ('010', TIMESTAMP '2026-11-22 19:43:33', 'Apple Music', NULL, TRUE, 'Accounting ', 'Fourth year (senior)'),
    ('011', TIMESTAMP '2026-11-22 19:51:05', 'Apple Music', DATE '2003-05-24', TRUE, 'Materials Science and Engineering ', 'Third year (junior)'),
    ('012', TIMESTAMP '2026-11-22 20:28:54', 'Spotify', DATE '2007-11-26', TRUE, 'Ex. Sci (pre med)', 'First year (freshman)'),
    ('013', TIMESTAMP '2026-11-22 20:29:02', 'Spotify', DATE '2006-09-03', TRUE, 'CIS', 'Second year (sophomore)'),
    ('014', TIMESTAMP '2026-11-22 20:34:35', 'Spotify', DATE '2007-09-29', TRUE, 'Bioengineering', 'Second year (sophomore)'),
    ('015', TIMESTAMP '2026-11-22 20:43:30', 'Apple Music', DATE '2007-10-20', TRUE, 'Accounting ', 'First year (freshman)'),
    ('016', TIMESTAMP '2026-11-22 20:49:46', 'Apple Music', DATE '2007-08-03', TRUE, 'Political Science ', 'Second year (sophomore)'),
    ('017', TIMESTAMP '2026-11-22 20:51:02', 'Apple Music', DATE '2004-09-17', FALSE, 'Biochemistry ', 'Other'),
    ('018', TIMESTAMP '2026-11-22 21:12:18', 'YouTube Music', DATE '2006-04-23', TRUE, 'Accounting ', 'Third year (junior)'),
    ('019', TIMESTAMP '2026-11-22 21:45:28', 'Apple Music', DATE '2007-07-31', TRUE, 'Health science ', 'First year (freshman)'),
    ('020', TIMESTAMP '2026-11-22 22:04:17', 'Apple Music', DATE '2007-04-03', TRUE, 'Computer Science', 'Second year (sophomore)'),
    ('021', TIMESTAMP '2026-11-22 23:03:08', 'Spotify', DATE '2007-07-22', TRUE, 'Public Health ', 'Second year (sophomore)'),
    ('022', TIMESTAMP '2026-11-23 08:32:08', 'Apple Music', DATE '2001-08-10', FALSE, NULL, 'Other'),
    ('023', TIMESTAMP '2026-11-23 10:12:23', 'Spotify', DATE '2006-06-17', TRUE, 'Marketing ', 'Third year (junior)'),
    ('024', TIMESTAMP '2026-11-23 10:37:18', 'Apple Music', DATE '2006-06-26', TRUE, 'Finance & Accounting', 'Third year (junior)');

INSERT INTO music_survey.genres (genre_id, genre_name) VALUES
    (1, 'Hip-Hop / Rap'),
    (2, 'R&B / Soul'),
    (3, 'Afrobeats'),
    (4, 'Pop'),
    (5, 'Latin'),
    (6, 'Rock'),
    (7, 'Country'),
    (8, 'Jazz'),
    (9, 'Gospel'),
    (10, 'Electronic / Dance');

INSERT INTO music_survey.listening_habits ("people_ID", genre_id, frequency) VALUES
    ('001', 1, 'Often'),
    ('001', 2, 'Often'),
    ('001', 3, 'Often'),
    ('001', 4, 'Often'),
    ('001', 5, 'Sometimes'),
    ('001', 6, 'Often'),
    ('001', 7, 'Rarely or never'),
    ('001', 8, 'Often'),
    ('001', 9, 'Rarely or never'),
    ('001', 10, 'Sometimes'),
    ('002', 1, 'Sometimes'),
    ('002', 2, 'Often'),
    ('002', 3, 'Often'),
    ('002', 4, 'Rarely or never'),
    ('002', 5, 'Sometimes'),
    ('002', 6, 'Rarely or never'),
    ('002', 7, 'Rarely or never'),
    ('002', 8, 'Rarely or never'),
    ('002', 9, 'Not familiar'),
    ('002', 10, 'Not familiar'),
    ('003', 1, 'Often'),
    ('003', 2, 'Rarely or never'),
    ('003', 3, 'Often'),
    ('003', 4, 'Rarely or never'),
    ('003', 5, 'Rarely or never'),
    ('003', 6, 'Rarely or never'),
    ('003', 7, 'Rarely or never'),
    ('003', 8, 'Rarely or never'),
    ('003', 9, 'Rarely or never'),
    ('003', 10, 'Rarely or never'),
    ('004', 1, 'Often'),
    ('004', 2, 'Often'),
    ('004', 3, 'Often'),
    ('004', 4, 'Sometimes'),
    ('004', 5, 'Rarely or never'),
    ('004', 6, 'Sometimes'),
    ('004', 7, 'Sometimes'),
    ('004', 8, 'Sometimes'),
    ('004', 9, 'Rarely or never'),
    ('004', 10, 'Rarely or never'),
    ('005', 1, 'Rarely or never'),
    ('005', 2, 'Sometimes'),
    ('005', 3, 'Sometimes'),
    ('005', 4, 'Often'),
    ('005', 5, 'Sometimes'),
    ('005', 6, 'Rarely or never'),
    ('005', 7, 'Rarely or never'),
    ('005', 8, 'Rarely or never'),
    ('005', 9, 'Rarely or never'),
    ('005', 10, 'Often'),
    ('006', 1, 'Often'),
    ('006', 2, 'Often'),
    ('006', 3, 'Rarely or never'),
    ('006', 4, 'Rarely or never'),
    ('006', 5, 'Rarely or never'),
    ('006', 6, 'Rarely or never'),
    ('006', 7, 'Rarely or never'),
    ('006', 8, 'Rarely or never'),
    ('006', 9, 'Rarely or never'),
    ('006', 10, 'Rarely or never'),
    ('007', 1, 'Sometimes'),
    ('007', 2, 'Often'),
    ('007', 3, 'Often'),
    ('007', 4, 'Rarely or never'),
    ('007', 5, 'Rarely or never'),
    ('007', 6, 'Rarely or never'),
    ('007', 7, 'Rarely or never'),
    ('007', 8, 'Rarely or never'),
    ('007', 9, 'Often'),
    ('007', 10, 'Rarely or never'),
    ('008', 1, 'Often'),
    ('008', 2, 'Often'),
    ('008', 3, 'Rarely or never'),
    ('008', 4, 'Not familiar'),
    ('008', 5, 'Not familiar'),
    ('008', 6, 'Sometimes'),
    ('008', 7, 'Not familiar'),
    ('008', 8, 'Sometimes'),
    ('008', 9, 'Rarely or never'),
    ('008', 10, 'Often'),
    ('009', 1, 'Often'),
    ('009', 2, 'Sometimes'),
    ('009', 3, 'Often'),
    ('009', 4, 'Often'),
    ('009', 5, 'Not familiar'),
    ('009', 6, 'Sometimes'),
    ('009', 7, 'Sometimes'),
    ('009', 8, 'Not familiar'),
    ('009', 9, 'Sometimes'),
    ('009', 10, 'Rarely or never'),
    ('010', 1, 'Sometimes'),
    ('010', 2, 'Often'),
    ('010', 3, 'Sometimes'),
    ('010', 4, 'Sometimes'),
    ('010', 5, 'Rarely or never'),
    ('010', 6, 'Rarely or never'),
    ('010', 7, 'Rarely or never'),
    ('010', 8, 'Sometimes'),
    ('010', 9, 'Often'),
    ('010', 10, 'Not familiar'),
    ('011', 1, 'Often'),
    ('011', 2, 'Often'),
    ('011', 3, 'Often'),
    ('011', 4, 'Often'),
    ('011', 5, 'Sometimes'),
    ('011', 6, 'Sometimes'),
    ('011', 7, 'Rarely or never'),
    ('011', 8, 'Often'),
    ('011', 9, 'Not familiar'),
    ('011', 10, 'Rarely or never'),
    ('012', 1, 'Often'),
    ('012', 2, 'Often'),
    ('012', 3, 'Often'),
    ('012', 4, 'Rarely or never'),
    ('012', 5, 'Not familiar'),
    ('012', 6, 'Not familiar'),
    ('012', 7, 'Not familiar'),
    ('012', 8, 'Not familiar'),
    ('012', 9, 'Not familiar'),
    ('012', 10, 'Not familiar'),
    ('013', 1, 'Often'),
    ('013', 2, 'Rarely or never'),
    ('013', 3, 'Rarely or never'),
    ('013', 4, 'Rarely or never'),
    ('013', 5, 'Rarely or never'),
    ('013', 6, 'Rarely or never'),
    ('013', 7, 'Rarely or never'),
    ('013', 8, 'Rarely or never'),
    ('013', 9, 'Not familiar'),
    ('013', 10, 'Not familiar'),
    ('014', 1, 'Sometimes'),
    ('014', 2, 'Sometimes'),
    ('014', 3, 'Often'),
    ('014', 4, 'Rarely or never'),
    ('014', 5, 'Not familiar'),
    ('014', 6, 'Not familiar'),
    ('014', 7, 'Rarely or never'),
    ('014', 8, 'Rarely or never'),
    ('014', 9, 'Often'),
    ('014', 10, 'Not familiar'),
    ('015', 1, 'Rarely or never'),
    ('015', 2, 'Sometimes'),
    ('015', 3, 'Sometimes'),
    ('015', 4, 'Not familiar'),
    ('015', 5, 'Not familiar'),
    ('015', 6, 'Not familiar'),
    ('015', 7, 'Not familiar'),
    ('015', 8, 'Rarely or never'),
    ('015', 9, 'Often'),
    ('015', 10, 'Not familiar'),
    ('016', 1, 'Often'),
    ('016', 2, 'Often'),
    ('016', 3, 'Often'),
    ('016', 4, 'Often'),
    ('016', 5, 'Rarely or never'),
    ('016', 6, 'Sometimes'),
    ('016', 7, 'Rarely or never'),
    ('016', 8, 'Often'),
    ('016', 9, 'Sometimes'),
    ('016', 10, 'Rarely or never'),
    ('017', 1, 'Sometimes'),
    ('017', 2, 'Sometimes'),
    ('017', 3, 'Sometimes'),
    ('017', 4, 'Sometimes'),
    ('017', 5, 'Not familiar'),
    ('017', 6, 'Sometimes'),
    ('017', 7, 'Not familiar'),
    ('017', 8, 'Sometimes'),
    ('017', 9, 'Not familiar'),
    ('017', 10, 'Sometimes'),
    ('018', 1, 'Often'),
    ('018', 2, 'Often'),
    ('018', 3, 'Rarely or never'),
    ('018', 4, 'Rarely or never'),
    ('018', 5, 'Rarely or never'),
    ('018', 6, 'Rarely or never'),
    ('018', 7, 'Rarely or never'),
    ('018', 8, 'Rarely or never'),
    ('018', 9, 'Rarely or never'),
    ('018', 10, 'Not familiar'),
    ('019', 1, 'Sometimes'),
    ('019', 2, 'Often'),
    ('019', 3, 'Not familiar'),
    ('019', 4, 'Rarely or never'),
    ('019', 5, 'Not familiar'),
    ('019', 6, 'Often'),
    ('019', 7, 'Not familiar'),
    ('019', 8, 'Sometimes'),
    ('019', 9, 'Rarely or never'),
    ('019', 10, 'Rarely or never'),
    ('020', 1, 'Sometimes'),
    ('020', 2, 'Often'),
    ('020', 3, 'Rarely or never'),
    ('020', 4, 'Rarely or never'),
    ('020', 5, 'Sometimes'),
    ('020', 6, 'Rarely or never'),
    ('020', 7, 'Rarely or never'),
    ('020', 8, 'Often'),
    ('020', 9, 'Sometimes'),
    ('020', 10, 'Rarely or never'),
    ('021', 1, 'Sometimes'),
    ('021', 2, 'Often'),
    ('021', 3, 'Sometimes'),
    ('021', 4, 'Rarely or never'),
    ('021', 5, 'Rarely or never'),
    ('021', 6, 'Rarely or never'),
    ('021', 7, 'Rarely or never'),
    ('021', 8, 'Rarely or never'),
    ('021', 9, 'Often'),
    ('021', 10, 'Rarely or never'),
    ('022', 1, 'Sometimes'),
    ('022', 2, 'Sometimes'),
    ('022', 3, 'Often'),
    ('022', 4, 'Sometimes'),
    ('022', 5, 'Rarely or never'),
    ('022', 6, 'Not familiar'),
    ('022', 7, 'Rarely or never'),
    ('022', 8, 'Rarely or never'),
    ('022', 9, 'Not familiar'),
    ('022', 10, 'Rarely or never'),
    ('023', 1, 'Often'),
    ('023', 2, 'Sometimes'),
    ('023', 3, 'Sometimes'),
    ('023', 4, 'Sometimes'),
    ('023', 5, 'Sometimes'),
    ('023', 6, 'Not familiar'),
    ('023', 7, 'Rarely or never'),
    ('023', 8, 'Rarely or never'),
    ('023', 9, 'Often'),
    ('023', 10, 'Not familiar'),
    ('024', 1, 'Often'),
    ('024', 2, 'Sometimes'),
    ('024', 3, 'Often'),
    ('024', 4, 'Sometimes'),
    ('024', 5, 'Not familiar'),
    ('024', 6, 'Not familiar'),
    ('024', 7, 'Not familiar'),
    ('024', 8, 'Not familiar'),
    ('024', 9, 'Rarely or never'),
    ('024', 10, 'Not familiar');

COMMIT;

-- Verify the import and count respondents by platform.
SELECT
    (SELECT COUNT(*) FROM music_survey.people) AS respondents,
    (SELECT COUNT(*) FROM music_survey.genres) AS genres,
    (SELECT COUNT(*) FROM music_survey.listening_habits) AS genre_ratings;

SELECT primary_platform, COUNT(*) AS respondents
FROM music_survey.people
GROUP BY primary_platform
ORDER BY respondents DESC, primary_platform;

ROLLBACK;

SELECT *
FROM music_survey.people
WHERE TRIM(primary_platform) ILIKE 'Apple Music'
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE TRIM(primary_platform) ILIKE 'Spotify'
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE TRIM(primary_platform) NOT ILIKE 'Spotify'
  AND TRIM(primary_platform) NOT ILIKE 'Apple Music'
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE is_college_student = TRUE
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE NOT is_college_student = TRUE
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE is_college_student = TRUE
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE TRIM(year_in_school) ILIKE 'First year (freshman)'
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE TRIM(year_in_school) ILIKE 'Second year (sophmore)'
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE TRIM(year_in_school) ILIKE 'Third year (junior)'
ORDER BY "people_ID";

SELECT *
FROM music_survey.people
WHERE TRIM(year_in_school) ILIKE 'Fourth year (senior)'
ORDER BY "people_ID";

SELECT
    g.genre_name,
    COUNT(*) AS often_count
FROM music_survey.listening_habits AS lh
JOIN music_survey.genres AS g
    ON lh.genre_id = g.genre_id
WHERE lh.frequency = 'Often'
GROUP BY g.genre_name
ORDER BY often_count DESC, g.genre_name;


SELECT
    g.genre_name,
    COUNT(*) AS often_count
FROM music_survey.listening_habits AS lh
JOIN music_survey.genres AS g
    ON lh.genre_id = g.genre_id
WHERE lh.frequency = 'Not familiar'
GROUP BY g.genre_name
ORDER BY often_count DESC, g.genre_name;


PRAGMA foreign_keys = ON;  
-- turns on foreign key checking

DROP TABLE IF EXISTS bullets_notes;
DROP TABLE IF EXISTS notes_tags;
DROP TABLE IF EXISTS notes;
DROP TABLE IF EXISTS internships;
DROP TABLE IF EXISTS bullets;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS interns;
-- ^^^^allows run if tables already exists

CREATE TABLE interns (
	intern_id INTEGER PRIMARY KEY,
	intern_first_name VARCHAR(50) NOT NULL,
	intern_last_name VARCHAR(50) NOT NULL,
	intern_email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE tags (
  tag_id INTEGER PRIMARY KEY,
  tag_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE bullets (
 bullet_id INTEGER PRIMARY KEY,
 bullet_text VARCHAR(1024) NOT NULL,
 bullet_date DATE NOT NULL
);

CREATE TABLE internships (
 internship_id INTEGER PRIMARY KEY,
 internship_company VARCHAR(100) NOT NULL,
 internship_role VARCHAR(75) NOT NULL,
 internship_start_date DATE NOT NULL,
 internship_end_date DATE,
 intern_id INTEGER NOT NULL,
 FOREIGN KEY (intern_id)
 REFERENCES interns(intern_id)
);

CREATE TABLE notes (
 note_id INTEGER PRIMARY KEY,
 note_title VARCHAR(50) NOT NULL,
 note_date DATE NOT NULL,
 note_text VARCHAR(1024) NOT NULL,
 note_numbered_result VARCHAR(1024),
 internship_id INTEGER NOT NULL,
 FOREIGN KEY (internship_id)
 REFERENCES internships(internship_id)
);

CREATE TABLE notes_tags (
note_id INTEGER NOT NULL,
tag_id INTEGER NOT NULL,
PRIMARY KEY (note_id, tag_id),
 FOREIGN KEY (note_id) REFERENCES notes(note_id),
 FOREIGN KEY (tag_id) REFERENCES tags(tag_id)
);

CREATE TABLE bullets_notes (
 bullet_id INTEGER NOT NULL,
 note_id INTEGER NOT NULL,
 PRIMARY KEY (bullet_id, note_id),
 FOREIGN KEY(bullet_id) REFERENCES bullets(bullet_id),
 FOREIGN KEY(note_id) REFERENCES notes(note_id)
);

INSERT INTO interns (intern_id, intern_first_name , intern_last_name , intern_email)
VALUES
 (1, 'Mina' , 'Ramsey' , 'mina@example.com'),
 (2, 'Alan' , 'Nala' , 'alan@example.com'),
 (3, 'David' , 'Hasselhoff', 'david@example.com'),
 (4, 'Tyler' , 'Riishee' , 'tyler@example.com'),
 (5, 'Tali' , 'ave' , 'tali@example.com');
 
 INSERT INTO tags(tag_id, tag_name)
 VALUES
 (1, 'Python'),
 (2, 'Research'),
 (3, 'Deadline'),
 (4, 'Practice'),
 (5, 'Presentation');
 
INSERT INTO bullets (bullet_id, bullet_text, bullet_date)
VALUES
 (4, 'Increased responsiveness', '2026-08-14'),
 (1, 'Cut load time from 4s to 1s', '2026-10-24'),
 (2, 'Automated server log cleanup in Python, saving 2 hours per week', '2026-11-03'),
 (3, 'Built a Python script that scored 50 model outputs for an AI agent evaluation', '2026-06-25');
 
 INSERT INTO internships(internship_id, internship_company, internship_role, internship_start_date, internship_end_date, intern_id)
VALUES
(1, 'Lockheed Martin' , 'Software Engineer' , '2026-10-23' , NULL, 1),
(2, 'Google' , 'Software Engineer' , '2026-08-14' , NULL , 4),
(3, 'NVIDIA' , 'Forward Deployed Engineer' , '2026-09-24' , NULL, 3),
(4, 'Anthropic' , 'AI Engineer' , '2026-06-22' ,'2026-08-20' , 5),
(5, 'New York Times' , 'IOS Developer' , '2026-06-05' , '2026-10-27' , 5);

INSERT INTO notes(note_id, note_title, note_date, note_text, note_numbered_result, internship_id)
VALUES
(1, 'First Win', '2026-08-14' , 'First real win at the internship!' , NULL , 2),
(2, 'Getting more comfortable' , '2026-08-20' , 'Improved readability across 5 different pages' , '5 pages' , 2),
(3,'Dream Job', '2026-10-23' , 'Finally a real engineer' , NULL, 1),
(4, 'Sped up the dashboard', '2026-10-24', 'Cached API calls so the dashboard loads faster', '4s to 1s', 1),
(5, 'Log cleanup script', '2026-10-26', 'Wrote a Python script that cleans the server logs', '2 hours saved per week', 1),
(6, 'Sprint deadline', '2026-10-28', 'Finished my ticket before the sprint deadline', NULL, 1),
(7, 'Team demo', '2026-10-30', 'Presented my dashboard work to the team', NULL, 1),
(8, 'Testing practice', '2026-11-02', 'Practiced writing Python tests with pytest', '12 tests written', 1),
(9, 'First PR approved', '2026-08-27', 'Got my first pull request approved before the deadline', NULL, 2),
(10, 'Onboarding', '2026-06-10', 'Set up the iOS project and ran it locally', NULL, 5),
(11, 'Agent eval research', '2026-06-24', 'Read papers on how to evaluate AI agents', NULL, 4),
(12, 'Eval scoring script', '2026-06-24', 'Wrote a Python script to score model outputs', '50 outputs scored', 4);

INSERT INTO notes_tags (note_id, tag_id)
VALUES
(1, 4), (2, 1), (4, 1), (4, 2), (5, 1), (6, 3), (7, 5),
(8, 1), (8, 4), (9, 3), (10, 4), (11, 2), (12, 1);

INSERT INTO bullets_notes (bullet_id, note_id)
VALUES
(1, 4), (2, 5), (3, 11), (3, 12), (4, 1);

--- Finds Which tags were used the most across notes
SELECT tag_name,
COUNT(*) AS times_used
FROM notes_tags
INNER JOIN tags ON notes_tags.tag_id = tags.tag_id
GROUP BY tags.tag_id, tag_name
ORDER BY times_used DESC, tag_name;

--number of different days logged
SELECT intern_first_name, COUNT(DISTINCT note_date) AS date_logged
FROM interns
LEFT JOIN internships ON interns.intern_id=internships.intern_id
LEFT JOIN notes ON internships.internship_id=notes.internship_id
GROUP BY interns.intern_id,intern_first_name
ORDER BY date_logged DESC, intern_first_name;

-- check for bullets with no measured result for xyz output 
SELECT bullet_text
FROM bullets
INNER JOIN bullets_notes ON bullets.bullet_id = bullets_notes.bullet_id
INNER JOIN notes ON notes.note_id = bullets_notes.note_id
GROUP BY bullets.bullet_id,bullet_text
HAVING COUNT(note_numbered_result) = 0;

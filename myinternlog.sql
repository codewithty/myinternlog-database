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

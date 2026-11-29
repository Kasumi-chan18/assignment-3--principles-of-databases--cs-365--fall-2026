-- SQLBook: Code
-- This maps the relationship where a single faculty member directs an academic program
CREATE TABLE directs_program (
    program_id SMALLINT NOT NULL,
    faculty_email VARCHAR(128) NOT NULL,
    PRIMARY KEY (program_id),
    UNIQUE (faculty_email),
    FOREIGN KEY (program_id) REFERENCES program(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (faculty_email) REFERENCES faculty(email) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

-- Indexing: This optimizes lookups filtering or joining by the director's faculty ID
CREATE INDEX idx_directs_prog_fac ON directs_program(faculty_email);

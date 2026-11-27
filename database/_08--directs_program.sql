-- This maps the relationship where a single faculty member directs an academic program
CREATE TABLE directs_program (
    program_id INT NOT NULL,
    faculty_id INT NOT NULL,
    PRIMARY KEY (program_id),
    UNIQUE (faculty_id),
    FOREIGN KEY (program_id) REFERENCES program(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (faculty_id) REFERENCES faculty(id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Indexing: This optimizes lookups filtering or joining by the director's faculty ID
CREATE INDEX idx_directs_prog_fac ON directs_program(faculty_id);

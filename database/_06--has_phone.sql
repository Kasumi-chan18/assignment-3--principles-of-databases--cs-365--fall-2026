-- This represents the 1:1 relationship between the faculty members and their phone extensions.
CREATE TABLE has_phone (
    faculty_id INT NOT NULL,
    extension VARCHAR(10) NOT NULL,
    PRIMARY KEY (faculty_id),
    UNIQUE (extension),
    FOREIGN KEY (faculty_id) REFERENCES faculty(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (extension) REFERENCES phone(extension) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Indexing: People search by phone extension frequently, so we can optimize this column.
CREATE INDEX idx_has_phone_ext ON has_phone(extension);

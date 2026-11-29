-- SQLBook: Code
-- This represents the 1:1 relationship between the faculty members emails and their phone extensions.
CREATE TABLE has_phone (
    faculty_email VARCHAR(128) NOT NULL,
    extension SMALLINT NOT NULL,
    PRIMARY KEY (faculty_email),
    UNIQUE (extension),
    FOREIGN KEY (faculty_email) REFERENCES faculty(email) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (extension) REFERENCES phone(extension) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

-- Indexing: People search by phone extension frequently, so we can optimize this column.
CREATE INDEX idx_has_phone_ext ON has_phone(extension);

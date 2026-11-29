-- SQLBook: Code
-- This connects the faculty members to their specific offices/rooms using surrogate IDs
CREATE TABLE assigned_to_room (
    faculty_email VARCHAR(128) NOT NULL,
    room_id SMALLINT NOT NULL,
    PRIMARY KEY (faculty_email),
    FOREIGN KEY (faculty_email) REFERENCES faculty(email) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (room_id) REFERENCES room(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

-- Indexing: This speeds up queries searching for which faculty are located in a specific room ID
CREATE INDEX idx_assigned_room_id ON assigned_to_room(room_id);

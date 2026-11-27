-- This connects the faculty members to their specific offices/rooms using surrogate IDs
CREATE TABLE assigned_to_room (
    faculty_id INT NOT NULL,
    room_id INT NOT NULL,
    PRIMARY KEY (faculty_id),
    FOREIGN KEY (faculty_id) REFERENCES faculty(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (room_id) REFERENCES room(id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Indexing: This speeds up queries searching for which faculty are located in a specific room ID
CREATE INDEX idx_assigned_room_id ON assigned_to_room(room_id);

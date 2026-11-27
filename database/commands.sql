USE ceta_faculty;

-- #1. Get the unique names of all faculty members and their departments, ordered by department
SELECT name AS Name, department AS Department
FROM faculty
ORDER BY department ASC;



-- #2. Get the names, department, and office locations of Computing Sciences faculty
SELECT f.name AS Name, f.department AS Department, r.location AS Location
FROM faculty f
JOIN assigned_to_room atr ON f.id = atr.faculty_id
JOIN room r ON atr.room_id = r.id
WHERE f.department = 'Computing Sciences'
ORDER BY f.name ASC;



-- #3. Get the names, department, office location, and extension of Computing Sciences faculty
SELECT f.name AS Name, f.department AS Department, r.location AS Location, hp.extension AS Extension
FROM faculty f
JOIN assigned_to_room atr ON f.id = atr.faculty_id
JOIN room r ON atr.room_id = r.id
JOIN has_phone hp ON f.id = hp.faculty_id
WHERE f.department = 'Computing Sciences'
ORDER BY f.name ASC;



-- #4. Faculty whose offices are on the second floor of the United Technologies (UT) building
SELECT DISTINCT f.name AS Name, f.department AS Department, r.location AS Location, hp.extension AS Extension
FROM faculty f
JOIN assigned_to_room atr ON f.id = atr.faculty_id
JOIN room r ON atr.room_id = r.id
JOIN has_phone hp ON f.id = hp.faculty_id
WHERE r.location LIKE 'UT 2%'
ORDER BY f.name ASC;


-- #5. Display the distinct full names of faculty members who run special programs
SELECT f.name AS Faculty, ' ' AS `...directs...`, CONCAT(p.name, ' (', f.department, ')') AS `Program (Department)`
FROM faculty f
JOIN directs_program dp ON f.id = dp.faculty_id
JOIN program p ON dp.program_id = p.id
ORDER BY f.name ASC;


-- #6. Show full names of faculty members who are assistant, associate, or full professors by rank
SELECT name AS Faculty, rank AS Rank
FROM faculty
WHERE rank IN ('Assistant Professor', 'Associate Professor', 'Professor')
ORDER BY FIELD(rank, 'Assistant Professor', 'Associate Professor', 'Professor'), name ASC;


-- #7. Faculty Separation & Office Move Transaction Updates
-- Deactivate extension 4502 (displays text TRUE/FALSE using conditional IF)
UPDATE phone
SET is_active = 0
WHERE extension = '4502';

-- This moves Professor Mingjun Li into the vacated office space (D 310A)
UPDATE assigned_to_room
SET room_id = (SELECT id FROM room WHERE location = 'D 310A')
WHERE faculty_id = (SELECT id FROM faculty WHERE name = 'Mingjun Li');

-- This delete the separated professor from the active faculty entity table
DELETE FROM faculty
WHERE name = 'Olusola Agboola';

-- Verification output showing the text status conversion requested by the professor
SELECT extension, IF(is_active = 1, 'TRUE', 'FALSE') AS is_active
FROM phone
WHERE extension = '4502';

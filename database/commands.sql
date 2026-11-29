-- SQLBook: Code
USE ceta_faculty;

-- #1. Get the unique names of all faculty members and their departments, ordered by department
SELECT CONCAT(first_name, ' ', last_name) AS Name, department AS Department
FROM faculty
ORDER BY department ASC;


-- #2. Get the names, department, and office locations of Computing Sciences faculty members
SELECT CONCAT(f.first_name, ' ', f.last_name) AS Name, f.department AS Department, CONCAT(r.building, ' ', r.number) AS Location
FROM faculty f
JOIN assigned_to_room atr ON f.email = atr.faculty_email
JOIN room r ON atr.room_id = r.id
WHERE f.department = 'Computing Sciences'
ORDER BY Name ASC;


-- #3. Get the names, department, office location, and extensions of Computing Sciences faculty members
SELECT CONCAT(f.first_name, ' ', f.last_name) AS Name, f.department AS Department, CONCAT(r.building, ' ', r.number) AS Location, hp.extension AS Extension
FROM faculty f
JOIN assigned_to_room atr ON f.email = atr.faculty_email
JOIN room r ON atr.room_id = r.id
JOIN has_phone hp ON f.email = hp.faculty_email
WHERE f.department = 'Computing Sciences'
ORDER BY Name ASC;


-- #4. Faculty members whose offices are on the second floor of the United Technologies (UT) building
SELECT DISTINCT CONCAT(f.first_name, ' ', f.last_name) AS Name, f.department AS Department, CONCAT(r.building, ' ', r.number) AS Location, hp.extension AS Extension
FROM faculty f
JOIN assigned_to_room atr ON f.email = atr.faculty_email
JOIN room r ON atr.room_id = r.id
JOIN has_phone hp ON f.email = hp.faculty_email
WHERE r.building = 'UT' AND r.number LIKE '2%'
ORDER BY Name ASC;


-- #5. Display the full names of faculty members who run special programs
SELECT CONCAT(f.first_name, ' ', f.last_name) AS Faculty, ' ' AS `...directs...`, CONCAT(p.name, ' (', p.department, ')') AS `Program (Department)`
FROM faculty f
JOIN directs_program dp ON f.email = dp.faculty_email
JOIN program p ON dp.program_id = p.id
ORDER BY FACULTY ASC;


-- #6. Show the full names of faculty members who are assistant, associate, or full professors
SELECT CONCAT(first_name, ' ', last_name) AS Faculty, department AS FacultyDept
FROM faculty
WHERE `rank` IN ('Assistant Professor', 'Associate Professor', 'Professor')
ORDER BY Faculty ASC;


-- #7. Faculty Division & Office Move Updates
-- Deactivate extension 4502 (Professor Olusola Agboola) in the phone table
UPDATE phone
SET is_active = 0
WHERE extension = '4502';

-- This moves Professor Mingjun Li into the vacated office space (D 310A)
UPDATE assigned_to_room
SET room_id = (SELECT id FROM room WHERE building = 'D' AND number = '310A')
WHERE faculty_email = (SELECT email FROM faculty WHERE last_name = 'Li' AND first_name = 'Mingjun');

-- This delete the separated professor (Olusola Agboola) from the active faculty entity table
DELETE FROM faculty
WHERE last_name = 'Agboola' AND first_name = 'Olusola';

-- Output showing the text status conversion requested by the professor
SELECT extension, IF(is_active = 1, 'TRUE', 'FALSE') AS is_active
FROM phone
WHERE extension = '4502';

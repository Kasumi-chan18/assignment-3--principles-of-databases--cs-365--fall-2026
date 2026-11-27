-- Enable the display of warnings after every statement
\W

DROP DATABASE IF EXISTS `ceta_faculty`;
CREATE DATABASE IF NOT EXISTS `ceta_faculty` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci;

USE ceta_faculty;

SOURCE _01--session_variables.sql
SOURCE _02--faculty.sql;
SOURCE _03--phone.sql;
SOURCE _04--room.sql;
SOURCE _05--program.sql;

-- New relational schema constraints.
SOURCE _06--has_phone.sql
SOURCE _07--assigned_to_room.sql
SOURCE _08--directs_program.sql

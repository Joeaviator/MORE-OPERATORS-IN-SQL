DROP TABLE IF EXISTS STUDENTS;
CREATE TABLE Students(
ADMIN_NO INT PRIMARY KEY,
NAME TEXT,
ADDRESS TEXT,
GENDER TEXT,
AGE INT);
--INSERT DATA
INSERT INTO Students(ADMIN_NO, NAME, ADDRESS, GENDER, AGE)
VALUES
(96, "Johna", "Bangui", "Male", 13),
(53, "Jake", "Beijing", "Male", 15),
(85, "Annabeth", "New Jersey", "Female", 12),
(12, "Thalia", "Paris", "Female", 19),
(1, "Chris", "Sofia", "Male", 15),
(39, "Javier", "Paris", "Male", 15),
(27, "Stacy", "Shangai", "Female", 13),
(52, "Gwen", "Perth", "Female", 13),
(67, "Miles", "Johannesburg", "Male", 12),
(19, "Peter", "Rio De Janerio", "Male", 17),
(18, "Piper", "Paris", "Female", 16),
(75, "Caroline", "Paris", "Female", 14);
--Display all the data
SELECT * FROM Students;
--Students Above or Equal to 13
SELECT * FROM Students WHERE AGE>=13;
--Which students come from Paris
SELECT * FROM Students WHERE ADDRESS='Paris';
--Which students come from Paris and are above 15
SELECT * FROM Students WHERE ADDRESS='Paris' AND AGE>=15;
--Which students come from Paris OR age above 15
SELECT * FROM Students WHERE ADDRESS='Paris' OR AGE>=15;
--WHO IS THE YOUGEST STUDENT
SELECT MIN(AGE) AS YOUNGEST_STUDENT FROM Students;
--Full Details of Youngest Student
SELECT * FROM Students WHERE AGE=(SELECT MIN(AGE) FROM Students);
--STUDENTS WHOSE NAME STARTS WITH J
SELECT * FROM Students WHERE NAME LIKE 'J%';
--STUDENTS WHOSE NAME STARTS WITH J
SELECT * FROM Students WHERE NAME LIKE '%e';
--Change the age of ADMIN_NO 85
UPDATE Students SET AGE=18 WHERE ADMIN_NO=85;
SELECT * FROM Students;
--DELETE STATEMENT
DELETE FROM Students WHERE AGE <13;
SELECT * FROM Students;
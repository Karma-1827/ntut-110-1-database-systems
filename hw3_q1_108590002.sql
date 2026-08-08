-- 1.a
SET SQL_SAFE_UPDATES = 0;
UPDATE `COURSE` SET `CreditHour` = 3 WHERE `CourseName` = 'Database Systems' AND `Department` = 'EECS';
select * from COURSE;

-- 1.b
DELETE FROM STUDENT WHERE Name = 'Edward' OR StudentNumber = '001';
select * from STUDENT;
select * from GRADE_REPORT;

-- 1.c
SELECT CourseName FROM SECTION as s, COURSE as c
WHERE c.CourseNumber = s.CourseNumber AND (s.`Year` = 2020 OR s.`Year` = 2021) AND s.Instructor = 'Liu';

-- 1.d 
SELECT SECTION.CourseNumber, SECTION.Semester, SECTION.Year, count(*) as number_of_students
FROM SECTION, GRADE_REPORT
WHERE SECTION.Instructor = 'Liu' AND GRADE_REPORT.SectionNumber = SECTION.SectionNumber
GROUP BY SECTION.SectionNumber;

-- 1.e
WITH PCN as (SELECT PrerequisiteCourseNumber 
FROM COURSE as c1 LEFT JOIN PREREQUISITE as p1 ON c1.CourseNumber = p1.CourseNumber
WHERE c1.CourseName = "Web Programming" AND c1.Department = "EECS")

SELECT  PrerequisiteCourseNumber, CourseName FROM PCN LEFT JOIN COURSE as c ON PCN.PrerequisiteCourseNumber = c.CourseNumber;

-- 1.f
WITH transcript as 
(SELECT s.`Name`, g.SectionNumber, g.Grade 
FROM STUDENT as s LEFT JOIN GRADE_REPORT as g ON s.StudentNumber = g.StudentNumber 
WHERE s.Class = 3 AND s.Major = 'EECS')

SELECT d.NAME, d.CourseNumber, c.CourseName, d.Semester, c.CreditHour, d.Year, d.Grade FROM 
(SELECT t.NAME, s.CourseNumber, s.Semester, s.Year, t.Grade FROM transcript as t LEFT JOIN SECTION as s ON t.SectionNumber = s.SectionNumber) 
as d LEFT JOIN COURSE as c ON d.CourseNumber = c.CourseNumber;

-- 1.g
SELECT DISTINCT s.Name 
FROM STUDENT as s LEFT JOIN GRADE_REPORT as g ON s.StudentNumber = g.StudentNumber 
WHERE g.Grade >= 80;

-- 1.h
SELECT s.Name, s.Major 
FROM STUDENT as s NATURAL LEFT JOIN GRADE_REPORT as g
GROUP BY s.StudentNumber HAVING MIN(g.Grade) > 60;

-- 1.i
WITH detail as 
(SELECT DISTINCT s.NAME, s.StudentNumber, s.Major 
FROM STUDENT as s LEFT JOIN GRADE_REPORT as g on s.StudentNumber = g.StudentNumber 
WHERE g.Grade < 60 ORDER BY s.StudentNumber)

SELECT d.NAME, d.Major from detail as d;

-- 1.j
WITH student as (SELECT * FROM STUDENT NATURAL LEFT JOIN GRADE_REPORT)
SELECT s.Name, ROUND(AVG(s.Grade),4) as AVERAGE 
FROM student AS s NATURAL LEFT JOIN SECTION WHERE SECTION.Year = 2021
GROUP BY s.StudentNumber 
HAVING AVG(s.Grade) > 80;

-- 1.k 
WITH detail as (SELECT Major, AVG(Grade) as avg FROM STUDENT
NATURAL LEFT JOIN GRADE_REPORT GROUP BY StudentNumber)

SELECT d.Major, COUNT(*) as count
FROM detail as d 
WHERE d.avg < 60 
GROUP BY d.Major;

-- 1.l
CREATE VIEW viewData as (
	SELECT st.Name, st.StudentNumber, c.CourseName, sc.Semester, sc.Year, g.Grade FROM STUDENT AS st
	INNER JOIN GRADE_REPORT as g ON st.StudentNumber = g.StudentNumber
	INNER JOIN SECTION as sc ON g.SectionNumber = sc.SectionNumber
	INNER JOIN COURSE as c ON sc.CourseNumber = c.CourseNumber
	ORDER BY st.StudentNumber ASC
);

SELECT * FROM viewData;

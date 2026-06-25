CREATE DATABASE IF NOT EXISTS MBCollege;
USE MBCollege;


CREATE TABLE IF NOT EXISTS student(
    Student_id INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Course VARCHAR(50),
    Marks INT
);



INSERT IGNORE INTO student
(Student_id, Name, Age, Course, Marks)
VALUES
(1, 'Amit',20, 'BCA', 85),
(2, 'Riya',21, 'MCA', 90),
(3, 'Rahul',19, 'BCA', 75),
(4, 'Neha',22, 'MCA', 88),
(5, 'Ankit',20, 'BSc', 70);

SELECT Name,Marks FROM student;

SELECT * FROM student;



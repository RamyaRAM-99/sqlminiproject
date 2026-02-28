CREATE DATABASE PROJECT01;

USE PROJECT01;

CREATE TABLE Student(
RollNumber BIGINT NOT NULL AUTO_INCREMENT,
Name VARCHAR(255) NOT NULL,
Age INT NOT NULL,
Phone BIGINT NOT NULL,
PRIMARY KEY (RollNumber)
);

CREATE TABLE Course(
ID BIGINT NOT NULL AUTO_INCREMENT,
Name VARCHAR(255) NOT NULL,
Price INT,
PRIMARY KEY (ID)
)

CREATE TABLE StudentCourse(
StudentID BIGINT NOT NULL,
CourseID BIGINT NOT NULL
);

INSERT INTO Student (Name,Age,Phone) VALUES ("Monica", 27, 9876543);
INSERT INTO Student (Name,Age,Phone) VALUES ("Phoebe", 29, 8765432);
INSERT INTO Student (Name,Age,Phone) VALUES ("Rachel", 25, 7654321);
INSERT INTO Student (Name,Age,Phone) VALUES ("Chandler", 25, 6543210);
INSERT INTO Student (Name,Age,Phone) VALUES ("Ross", 26, 5432109);
INSERT INTO Student (Name,Age,Phone) VALUES ("Joeyy", 28, 4321098);


INSERT INTO Course (Name,Price) VALUES ("Automation Testing", 10000);
INSERT INTO Course (Name,Price) VALUES ("Manual Testing", 8000);
INSERT INTO Course (Name,Price) VALUES ("API Testing", 6000);
INSERT INTO Course (Name,Price) VALUES ("SQL Testing", 4000);


INSERT INTO StudentCourse (StudentID,CourseID) VALUES (6,2);
INSERT INTO StudentCourse (StudentID,CourseID) VALUES (5,4);
INSERT INTO StudentCourse (StudentID,CourseID) VALUES (1,1);
INSERT INTO StudentCourse (StudentID,CourseID) VALUES (4,1);
INSERT INTO StudentCourse (StudentID,CourseID) VALUES (2,2);
INSERT INTO StudentCourse (StudentID,CourseID) VALUES (3,3);

SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM StudentCourse;

ALTER TABLE StudentCourse ADD FOREIGN KEY (StudentID) REFERENCES Student(RollNumber);

ALTER TABLE StudentCourse ADD FOREIGN KEY (CourseID) REFERENCES Course(ID);

SELECT * FROM StudentCourse WHERE StudentID = 6;



SELECT S.Name AS StudentName, C.Name AS CourseName
FROM Student S
JOIN StudentCourse SC ON S.RollNumber = SC.StudentID
JOIN Course C ON SC.CourseID = C.ID;


SELECT C.Name, COUNT(SC.StudentID) AS TotalStudents
FROM Course C
JOIN StudentCourse SC ON C.ID = SC.CourseID
GROUP BY C.Name;


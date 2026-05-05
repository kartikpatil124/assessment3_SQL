use company;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

SELECT * FROM Students;

INSERT INTO Students VALUES
(1,'John','Doe','john@email.com','2000-01-15','2022-08-01'),
(2,'Jane','Smith','jane@email.com','1999-05-25','2021-08-01'),
(3,'Kartik','Patil','kartik@email.com','2000-01-15','2022-08-01'),
(4,'Lucky','Patil','Lucky@email.com','1999-05-25','2021-08-01'),
(5,'Rohit','Mehta','rohit.mehta5@company.com','1985-06-06','2022-08-01'),
(6,'Pooja','Shah','pooja.shah6@company.com','1991-05-25','2021-08-01'),
(7,'Arjun','Nair','arjun.nair7@company.com','1989-01-15','2022-08-01'),
(8,'Anjali','Desai','anjali.desai8@company.com','1994-05-25','2021-08-01'),
(9,'Vikas','Yadav','vikas.yadav9@company.com','1982-01-15','2022-08-01'),
(10,'Riya','Kapoor','riya.kapoor10@company.com','1996-05-25','2021-08-01');



CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    DepartmentID INT,
    Credits INT
);

INSERT INTO Courses VALUES
(101,'Introduction to SQL',1,3),
(102,'Data Structures',2,4),
(103,'Introduction to SQL',1,3),
(104,'Data Structures',2,4),
(105,'Introduction to SQL',1,3),
(106,'Data Structures',2,4),
(107,'Introduction to SQL',1,3),
(108,'Data Structures',2,4),
(109,'Introduction to SQL',1,3),
(110,'Data Structures',2,4);


SELECT * FROM Courses;


CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT
);


INSERT INTO Instructors VALUES
(1,'Saurabh','Jain','saurabh.jain11@company.com',1),
(2,'Meera','Reddy','meera.reddy12@company.com',2),
(3,'Aditya','Kumar','aditya.kumar13@company.com',1),
(4,'Bob','Lee','kavya.agarwal14@company.com',2),
(5,'Kavya','Agarwal','manish.chauhan15@company.com',1),
(6,'Manish','Chauhan','isha.kaur16@company.com',2),
(7,'Isha','Kaur','deepak.roy17@company.com',1),
(8,'Deepak','Roy','simran.das18@company.com',2),
(9,'Simran','Das','amit.sharma19@company.com',1),
(10,'Amit','Sharma','priya.patel20@company.com',2);   


SELECT * FROM Instructors;

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE
);

INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,2,102,'2021-09-01'),
(3,3,103,'2020-07-01'),
(4,4,104,'2019-06-01'),
(5,5,105,'2016-05-01'),
(6,6,106,'2018-04-01'),
(7,7,107,'2024-03-01'),
(8,8,108,'2019-02-01'),
(9,9,109,'2022-10-01'),
(10,10,110,'2012-12-01');
  

select * from Enrollments;



CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

INSERT INTO Departments VALUES
(1,'Computer Science'),
(2,'Mathematics'),
(3,'Data Analyst'),
(4,'HR'),
(5,'Backend Developer'),
(6,'Software Engineer'),
(7,'Computer Science'),
(8,'Manager'),
(9,'Data Analyst'),
(10,'Frontend Developer');





SELECT * FROM Students
WHERE EnrollmentDate > '2022-01-01';


SELECT * FROM Courses
WHERE DepartmentID = 2
LIMIT 5;


SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID;


SELECT StudentID
FROM Enrollments
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) = 2;


SELECT DISTINCT StudentID FROM Enrollments;


SELECT AVG(Credits) FROM Courses;


SELECT d.DepartmentName, COUNT(e.StudentID)
FROM Departments d
JOIN Courses c ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentName;


SELECT s.FirstName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;


SELECT s.FirstName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;


SELECT * FROM Students
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments
);


SELECT StudentID, YEAR(EnrollmentDate) AS Year
FROM Students;


SELECT CONCAT(FirstName,' ',LastName) AS FullName
FROM Instructors;


SELECT CourseID,
COUNT(StudentID) OVER (ORDER BY CourseID) AS RunningTotal
FROM Enrollments;


SELECT FirstName,
CASE
    WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
    ELSE 'Junior'
END AS Status
FROM Students;


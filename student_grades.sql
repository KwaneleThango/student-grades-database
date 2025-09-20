-- Student Grades Database (Personal Practice Project)
-- Built by Kwanele Thango
-- Practice project for SQL queries and database management

-- Create tables
CREATE TABLE Students (
  StudentID INTEGER PRIMARY KEY,
  Name TEXT,
  Age INTEGER
);

CREATE TABLE Subjects (
  SubjectID INTEGER PRIMARY KEY,
  SubjectName TEXT
);

CREATE TABLE Marks (
  MarkID INTEGER PRIMARY KEY,
  StudentID INTEGER,
  SubjectID INTEGER,
  Mark INTEGER,
  FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
  FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID)
);

-- Insert sample data
INSERT INTO Students (StudentID, Name, Age) VALUES (1, 'Kwanele', 21);
INSERT INTO Students (StudentID, Name, Age) VALUES (2, 'Lindani', 20);
INSERT INTO Students (StudentID, Name, Age) VALUES (3, 'Thandeka', 22);

INSERT INTO Subjects (SubjectID, SubjectName) VALUES (1, 'Mathematics');
INSERT INTO Subjects (SubjectID, SubjectName) VALUES (2, 'Life Sciences');
INSERT INTO Subjects (SubjectID, SubjectName) VALUES (3, 'English');

INSERT INTO Marks (MarkID, StudentID, SubjectID, Mark) VALUES (1, 1, 1, 88);
INSERT INTO Marks (MarkID, StudentID, SubjectID, Mark) VALUES (2, 1, 2, 92);
INSERT INTO Marks (MarkID, StudentID, SubjectID, Mark) VALUES (3, 2, 1, 76);
INSERT INTO Marks (MarkID, StudentID, SubjectID, Mark) VALUES (4, 2, 3, 81);
INSERT INTO Marks (MarkID, StudentID, SubjectID, Mark) VALUES (5, 3, 2, 95);
INSERT INTO Marks (MarkID, StudentID, SubjectID, Mark) VALUES (6, 3, 3, 89);

-- Sample queries

-- 1) Show all students and their marks
SELECT Students.Name, Subjects.SubjectName, Marks.Mark
FROM Marks
JOIN Students ON Marks.StudentID = Students.StudentID
JOIN Subjects ON Marks.SubjectID = Subjects.SubjectID;

-- 2) Find highest mark in each subject
SELECT Subjects.SubjectName, MAX(Marks.Mark) AS HighestMark
FROM Marks
JOIN Subjects ON Marks.SubjectID = Subjects.SubjectID
GROUP BY Subjects.SubjectName;

-- 3) Show average mark per student
SELECT Students.Name, ROUND(AVG(Marks.Mark), 2) AS AverageMark
FROM Marks
JOIN Students ON Marks.StudentID = Students.StudentID
GROUP BY Students.Name;

-- 4) Show students who scored above 90 in Life Sciences
SELECT Students.Name, Marks.Mark
FROM Marks
JOIN Students ON Marks.StudentID = Students.StudentID
JOIN Subjects ON Marks.SubjectID = Subjects.SubjectID
WHERE Subjects.SubjectName='Life Sciences' AND Marks.Mark>90;


Create database UniversityITUS
use UniversityITUS

-- 1. PostalAddress
CREATE TABLE PostalAddress (
    Add_PostalCode VARCHAR(10) PRIMARY KEY,
    Add_Street VARCHAR(100) NOT NULL,
    Add_City VARCHAR(50) NOT NULL
);

-- 2. Room
CREATE TABLE Room (
    RoomID INT CHECK (RoomID > 0) PRIMARY KEY,
    RoomNo VARCHAR(20) NOT NULL,
    Building VARCHAR(50) NOT NULL,
    Floor INT NOT NULL,
    Capacity INT NOT NULL
);

-- 3. Department
CREATE TABLE Department (
    DepartmentID INT CHECK (DepartmentID > 0) PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL,
    FacultyDivision VARCHAR(100),
    HeadID INT NULL
);

-- 4. Course
CREATE TABLE Course (
    CourseCode VARCHAR(10) PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    Description TEXT,
    CreditHours INT NOT NULL,
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
        ON DELETE NO ACTION ON UPDATE CASCADE
);

-- 5. Faculty
CREATE TABLE Faculty (
    FacultyID INT CHECK (FacultyID > 0) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Qualification VARCHAR(100),
    Designation VARCHAR(50),
    PhoneNo VARCHAR(15),
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
        ON DELETE NO ACTION ON UPDATE CASCADE
);

-- 6. Add FK for HeadID after Faculty is defined
ALTER TABLE Department
ADD FOREIGN KEY (HeadID) REFERENCES Faculty(FacultyID)
   

-- 7. Semester
CREATE TABLE Semester (
    SemesterID INT CHECK (SemesterID > 0) PRIMARY KEY,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    AddDropDeadline DATE NOT NULL,
    Name VARCHAR(50) NOT NULL
);

-- 8. Student
CREATE TABLE Student (
    StudentID INT CHECK (StudentID > 0) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    DOB DATE NOT NULL,
    Add_PostalCode VARCHAR(10),
    FOREIGN KEY (Add_PostalCode) REFERENCES PostalAddress(Add_PostalCode)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- 9. GraduateStudent
CREATE TABLE GraduateStudent (
    StudentID INT PRIMARY KEY,
    ResearchArea VARCHAR(100),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 10. UndergraduateStudent
CREATE TABLE UndergraduateStudent (
    StudentID INT PRIMARY KEY,
    ProgramLevel VARCHAR(50),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 11. StudentPhone
CREATE TABLE StudentPhone (
    PhoneNumber VARCHAR(15) NOT NULL,
    StudentID INT NOT NULL,
    PRIMARY KEY (PhoneNumber, StudentID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 12. Registration
CREATE TABLE Registration (
    StudentID INT NOT NULL,
    CourseCode VARCHAR(10) NOT NULL,
    SemesterID INT NOT NULL,
    RegDate DATE,
    Status VARCHAR(20),
    Grade VARCHAR(2),
    GradeDate DATE,
    PRIMARY KEY (StudentID, CourseCode, SemesterID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (CourseCode) REFERENCES Course(CourseCode)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (SemesterID) REFERENCES Semester(SemesterID)
        ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE CoursePrerequisite (
    CourseCode VARCHAR(10) NOT NULL,
    PrerequisiteCode VARCHAR(10) NOT NULL,
    PRIMARY KEY (CourseCode, PrerequisiteCode),
    FOREIGN KEY (CourseCode) REFERENCES Course(CourseCode),
    FOREIGN KEY (PrerequisiteCode) REFERENCES Course(CourseCode)
      
);




-- 14. CourseSemester
CREATE TABLE CourseSemester (
    CourseCode VARCHAR(10) NOT NULL,
    SectionNumber VARCHAR(10) NOT NULL,
    SemesterID INT NOT NULL,
    PRIMARY KEY (CourseCode, SectionNumber, SemesterID),
    FOREIGN KEY (CourseCode) REFERENCES Course(CourseCode)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (SemesterID) REFERENCES Semester(SemesterID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 15. VisitingFaculty
CREATE TABLE VisitingFaculty (
    FacultyID INT PRIMARY KEY,
    ContractDuration VARCHAR(20),
    VisitDays VARCHAR(100),
    FOREIGN KEY (FacultyID) REFERENCES Faculty(FacultyID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 16. FullTimeFaculty
CREATE TABLE FullTimeFaculty (
    FacultyID INT PRIMARY KEY,
    Salary DECIMAL(10, 2),
    WorkHours VARCHAR(20),
    OfficeNo VARCHAR(20),
    FOREIGN KEY (FacultyID) REFERENCES Faculty(FacultyID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 17. AdministrativeStaff
CREATE TABLE AdministrativeStaff (
    StaffID INT CHECK (StaffID > 0) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Position VARCHAR(50),
    PhoneNumber VARCHAR(15),
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
        ON DELETE NO ACTION ON UPDATE CASCADE
);

-- 18. TeachingAssignment
CREATE TABLE TeachingAssignment (
    FacultyID INT NOT NULL,
    CourseCode VARCHAR(10) NOT NULL,
    PRIMARY KEY (FacultyID, CourseCode),
    FOREIGN KEY (FacultyID) REFERENCES Faculty(FacultyID),
    FOREIGN KEY (CourseCode) REFERENCES Course(CourseCode)
      
);

-- 19. TimeTable
CREATE TABLE TimeTable (
    TimeTableID INT CHECK (TimeTableID > 0) PRIMARY KEY,
    FacultyID INT NULL,
    CourseCode VARCHAR(10) NOT NULL,
    RoomID INT NOT NULL,
    Day VARCHAR(15),
    StartTime TIME,
    EndTime TIME,
    FOREIGN KEY (FacultyID) REFERENCES Faculty(FacultyID)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (CourseCode) REFERENCES Course(CourseCode),
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID)
        ON DELETE NO ACTION ON UPDATE CASCADE
);

CREATE TABLE EmergencyContact (
    PhoneNumber VARCHAR(20),
    RelationShip VARCHAR(20),
    ContactName VARCHAR(20),
    StudentID INT NOT NULL,
    
    PRIMARY KEY (StudentID, ContactName),
    
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);










-------------------INSERTING VALUES----------------------

--PostalAddress
INSERT INTO PostalAddress (Add_PostalCode, Add_Street, Add_City)
VALUES
('54000', 'Main Blvd', 'Lahore'),
('54001', 'Jail Road', 'Lahore'),
('54002', 'Mall Road', 'Lahore'),
('55000', 'University Road', 'Karachi'),
('55001', 'Shahrah-e-Faisal', 'Karachi'),
('60000', 'College Road', 'Islamabad'),
('60001', 'Blue Area', 'Islamabad'),
('61000', 'Airport Road', 'Rawalpindi'),
('62000', 'Model Town', 'Multan'),
('63000', 'Saddar', 'Peshawar'),
('54003', 'Garden Town', 'Lahore'),
('55002', 'Defence', 'Karachi'),
('60002', 'F-8 Markaz', 'Islamabad'),
('61001', 'Murree Road', 'Rawalpindi'),
('62001', 'Boson Road', 'Multan');

--Department
INSERT INTO Department (DepartmentID, DeptName, FacultyDivision, HeadID)
VALUES
(1, 'Computer Science', 'Computing', NULL),
(2, 'Software Engineering', 'Computing', NULL),
(3, 'Information Technology', 'Computing', NULL),
(4, 'Data Science', 'Computing', NULL),
(5, 'Cyber Security', 'Computing', NULL),
(6, 'Artificial Intelligence', 'Computing', NULL),
(7, 'Mechanical Engineering', 'Engineering', NULL),
(8, 'Electrical Engineering', 'Engineering', NULL),
(9, 'Data Science', 'Science', NULL),
(10, 'IT Management', 'Business', NULL),
(11, 'Computer Networks', 'Computing', NULL),
(12, 'Machine Learning', 'Computing', NULL),
(13, 'Database Systems', 'Computing', NULL),
(14, 'Robotics', 'Engineering', NULL),
(15, 'Digital Forensics', 'Computing', NULL);

--Faculty
INSERT INTO Faculty (FacultyID, FirstName, LastName, Qualification, Designation, PhoneNo, DepartmentID)
VALUES
(201, 'Ali', 'Khan', 'PhD Computer Science', 'Professor', '03001234567', 1),
(202, 'Sana', 'Sheikh', 'PhD SE', 'Associate Professor', '03011234567', 2),
(203, 'Zain', 'Raza', 'PhD IT', 'Assistant Professor', '03021234567', 3),
(204, 'Hira', 'Javed', 'PhD Data Science', 'Professor', '03031234567', 4),
(205, 'Amna', 'Rafiq', 'PhD Cyber Security', 'Assistant Professor', '03041234567', 5),
(206, 'Bilal', 'Hassan', 'PhD AI', 'Professor', '03051234567', 6),
(207, 'Tariq', 'Nawaz', 'PhD CS', 'Associate Professor', '03061234567', 1),
(208, 'Kiran', 'Malik', 'PhD SE', 'Lecturer', '03071234567', 2),
(209, 'Hamza', 'Ali', 'PhD Networks', 'Senior Lecturer', '03081234567', 11),
(210, 'Ayesha', 'Zahid', 'PhD ML', 'Assistant Professor', '03091234567', 12),
(211, 'Usman', 'Qamar', 'PhD Machine Learning', 'Professor', '03101234567', 12),
(212, 'Maha', 'Iftikhar', 'PhD Databases', 'Lecturer', '03111234567', 13),
(213, 'Fahad', 'Iqbal', 'PhD Digital Forensics', 'Lecturer', '03121234567', 15),
(214, 'Zoya', 'Rehman', 'PhD DS', 'Assistant Professor', '03131234567', 9),
(215, 'Noman', 'Yousaf', 'PhD ITM', 'Associate Professor', '03141234567', 10);

--FullTimeFaculty
INSERT INTO FullTimeFaculty (FacultyID, Salary, WorkHours, OfficeNo) VALUES
(201, 180000, '9am-5pm', 'CB1-206A'),
(202, 160000, '9am-4pm', 'STD-404'),
(203, 140000, '10am-5pm', 'SEN-303'),
(204, 180000, '8am-4pm', 'SEN-402'),
(205, 135000, '9am-3pm', 'CB1-505'),
(206, 200000, '9am-5pm', 'STD-404'),
(207, 150000, '10am-4pm', 'CB1-102'),
(211, 190000, '9am-5pm', 'STD-504'),
(215, 155000, '9am-4pm', 'STD-300');

--VisitingFaculty
INSERT INTO VisitingFaculty (FacultyID, ContractDuration, VisitDays) VALUES
(208, '6 months', 'Mon-Wed'),
(209, '1 year', 'Fri-Sat'),
(210, '6 months', 'Tue-Thu'),
(212, '1 year', 'Mon-Wed'),
(213, '6 months', 'Sat-Sun'),
(214, '1 year', 'Tue-Thu');

--Updating Department HEAD
UPDATE Department SET HeadID = 201 WHERE DepartmentID = 1;
UPDATE Department SET HeadID = 202 WHERE DepartmentID = 2;
UPDATE Department SET HeadID = 203 WHERE DepartmentID = 3;
UPDATE Department SET HeadID = 204 WHERE DepartmentID = 4;
UPDATE Department SET HeadID = 205 WHERE DepartmentID = 5;
UPDATE Department SET HeadID = 206 WHERE DepartmentID = 6;
UPDATE Department SET HeadID = 207 WHERE DepartmentID = 7;
UPDATE Department SET HeadID = 208 WHERE DepartmentID = 8;
UPDATE Department SET HeadID = 209 WHERE DepartmentID = 9;
UPDATE Department SET HeadID = 210 WHERE DepartmentID = 10;
UPDATE Department SET HeadID = 211 WHERE DepartmentID = 11;
UPDATE Department SET HeadID = 212 WHERE DepartmentID = 12;
UPDATE Department SET HeadID = 213 WHERE DepartmentID = 13;
UPDATE Department SET HeadID = 214 WHERE DepartmentID = 14;
UPDATE Department SET HeadID = 215 WHERE DepartmentID = 15;

--Student
INSERT INTO Student (StudentID, FirstName, LastName, Email, DOB, Add_PostalCode) VALUES
(1, 'Ahsan', 'Ali', 'ahsan.ali@umt.edu.pk', '2002-04-15', 54000),
(2, 'Sara', 'Khan', 'sara.khan@umt.edu.pk', '2003-06-12', 54001),
(3, 'Bilal', 'Ahmed', 'bilal.ahmed@umt.edu.pk', '2001-09-30', 54002),
(4, 'Zara', 'Iqbal', 'zara.iqbal@umt.edu.pk', '2004-02-20', 55000),
(5, 'Hamza', 'Rehman', 'hamza.rehman@umt.edu.pk', '2002-11-08', 55001),
(6, 'Nida', 'Rafiq', 'nida.rafiq@umt.edu.pk', '2000-12-22', 60000),
(7, 'Usman', 'Farooq', 'usman.farooq@umt.edu.pk', '2001-01-17', 60001),
(8, 'Rabia', 'Shahid', 'rabia.shahid@umt.edu.pk', '2003-08-11', 61000),
(9, 'Ali', 'Javed', 'ali.javed@umt.edu.pk', '2000-03-05', 62000),
(10, 'Areeba', 'Kamal', 'areeba.kamal@umt.edu.pk', '2002-10-10', 63000),
(11, 'Tariq', 'Hussain', 'tariq.hussain@umt.edu.pk', '1999-07-03', 54003),
(12, 'Mehwish', 'Aslam', 'mehwish.aslam@umt.edu.pk', '2001-06-14', 55002),
(13, 'Junaid', 'Malik', 'junaid.malik@umt.edu.pk', '2004-01-19', 60002),
(14, 'Sana', 'Naveed', 'sana.naveed@umt.edu.pk', '2003-05-28', 61001),
(15, 'Hassan', 'Raza', 'hassan.raza@umt.edu.pk', '2002-03-23', 62001);

--StudentPhone
INSERT INTO StudentPhone (PhoneNumber, StudentID) VALUES
('03001234567', 1),
('03009876543', 1),
('03111222333', 2),
('03214567890', 3),
('03335678901', 4),
('03446789012', 5),
('03017654321', 6),
('03118990011', 7),
('03229998877', 8),
('03337775566', 9),
('03448886655', 10),
('03005554433', 11),
('03114443322', 12),
('03212345678', 13),
('03319876543', 14),
('03413456789', 15),
('03110009988', 2),
('03007778899', 5),
('03330001122', 6),
('03446667788', 9);

--UndergraduateStudent
INSERT INTO UndergraduateStudent (StudentID, ProgramLevel) VALUES
(1, 'BSCS'),
(2, 'BSIT'),
(3, 'BSCS'),
(4, 'BSSE'),
(5, 'BSCS'),
(7, 'BSSE'),
(8, 'BSIT'),
(10, 'BSCS'),
(12, 'BSSE');

--GraduateStudent
INSERT INTO GraduateStudent (StudentID, ResearchArea) VALUES
(6, 'Artificial Intelligence'),
(9, 'Computer Networks'),
(11, 'Cybersecurity'),
(13, 'Data Science'),
(14, 'Software Engineering'),
(15, 'Machine Learning');

--Course
INSERT INTO Course (CourseCode, Title, Description, CreditHours, DepartmentID)
VALUES 
-- Undergraduate Courses 
('CS101', 'Intro to Programming', 'Basics of programming using C/C++.', 3, 1),  -- Computer Science
('CS102', 'OOP with Java', 'Object-oriented concepts and Java programming.', 3, 1),  -- Computer Science
('CS201', 'Discrete Mathematics', 'Logic, sets, combinatorics, and graph theory.', 3, 1),  -- Computer Science
('CS202', 'Data Structures', 'Analysis and implementation of data structures.', 3, 1),  -- Computer Science
('SE210', 'Software Requirements Eng.', 'Eliciting and documenting software requirements.', 3, 2),  -- Software Engineering
('SE220', 'Software Testing', 'Testing techniques and tools.', 3, 2),  -- Software Engineering
('IT115', 'Computer Fundamentals', 'Hardware and software fundamentals.', 2, 3),  -- Information Technology
('IT210', 'Web Development', 'Client/server web technologies.', 3, 3),  -- Information Technology

-- Graduate Courses 
('CS601', 'Advanced Algorithms', 'Advanced algorithm design and complexity.', 3, 1),  -- Computer Science
('DS602', 'Data Mining', 'Mining patterns from large datasets.', 3, 4),  -- Data Science
('BD605', 'Big Data Analytics', 'Large-scale data processing and analytics.', 3, 4),  -- Data Science
('AI603', 'Artificial Intelligence', 'AI models, search, and problem solving.', 3, 6),  -- Artificial Intelligence
('AI610', 'Deep Learning', 'Neural networks and deep learning techniques.', 3, 6),  -- Artificial Intelligence
('CN604', 'Computer Networks', 'Data communication and network protocols.', 3, 11),  -- Computer Networks
('CN610', 'Cloud Computing', 'Virtualization and cloud infrastructure.', 3, 11);  -- Computer Networks

--CoursePrerequisite
INSERT INTO CoursePrerequisite (CourseCode, PrerequisiteCode)
VALUES
-- Undergraduate course prerequisites
('CS102', 'CS101'),         -- OOP requires Intro to Programming
('CS201', 'CS101'),         -- Discrete Math after Programming
('CS202', 'CS101'),         -- Data Structures requires Intro
('SE210', 'CS102'),         -- Requirements Eng after OOP
('SE220', 'SE210'),         -- Testing after Requirements Eng

-- Graduate course prerequisites
('CS601', 'CS202'),         -- Adv Algorithms after Data Structures
('DS602', 'CS202'),         -- Data Mining after Data Structures
('AI603', 'CS202'),         -- AI after Data Structures
('AI610', 'AI603'),         -- Deep Learning after AI
('BD605', 'DS602');         -- Big Data after Data Mining

--Semester
INSERT INTO Semester (SemesterID, StartDate, EndDate, AddDropDeadline, Name)
VALUES
(1, '2023-01-10', '2023-05-20', '2023-01-25', 'Spring 2023'),
(2, '2023-08-15', '2023-12-20', '2023-08-30', 'Fall 2023'),
(3, '2024-01-09', '2024-05-18', '2024-01-24', 'Spring 2024'),
(4, '2024-08-20', '2024-12-22', '2024-09-01', 'Fall 2024'),
(5, '2025-01-13', '2025-05-24', '2025-01-28', 'Spring 2025');

--CourseSemester
INSERT INTO CourseSemester (CourseCode, SectionNumber, SemesterID)
VALUES
('CS101', 'Y-1', 1),
('CS102', 'Y-2', 1),
('CS201', 'Y-3', 2),
('CS202', 'Y-4', 2),
('IT115', 'Y-5', 3),
('IT210', 'Y-6', 3),
('SE210', 'Y-7', 4),
('SE220', 'Y-8', 4),
('CS601', 'V-9', 3),
('DS602', 'V-10', 3),
('AI603', 'V-11', 4),
('AI610', 'V-12', 4),
('CN604', 'V-13', 5),
('BD605', 'V-14', 5),
('CN610', 'V-15', 5);

--Registration
INSERT INTO Registration (StudentID, CourseCode, SemesterID, RegDate, Status, Grade, GradeDate)
VALUES
-- Undergraduate Students (IDs 1 to 10)
(1, 'CS101', 1, '2023-01-12', 'Enrolled', NULL, NULL),
(1, 'CS102', 1, '2023-01-12', 'Enrolled', NULL, NULL),

(2, 'CS201', 2, '2023-08-18', 'Completed', 'B+', '2023-12-21'),
(2, 'CS202', 2, '2023-08-18', 'Completed', 'A', '2023-12-21'),

(3, 'IT115', 3, '2024-01-15', 'Enrolled', NULL, NULL),
(3, 'IT210', 3, '2024-01-15', 'Enrolled', NULL, NULL),

(4, 'SE210', 4, '2024-08-22', 'Dropped', NULL, NULL),
(4, 'SE220', 4, '2024-08-22', 'Enrolled', NULL, NULL),

(5, 'CS102', 1, '2023-01-13', 'Completed', 'A-', '2023-05-20'),
(5, 'CS201', 2, '2023-08-20', 'Completed', 'B', '2023-12-20'),

(6, 'CS202', 2, '2023-08-21', 'Enrolled', NULL, NULL),
(6, 'IT210', 3, '2024-01-11', 'Enrolled', NULL, NULL),

(7, 'SE210', 4, '2024-08-21', 'Enrolled', NULL, NULL),
(7, 'IT115', 3, '2024-01-14', 'Completed', 'B+', '2024-05-18'),

(8, 'CS101', 1, '2023-01-14', 'Completed', 'A', '2023-05-20'),
(8, 'CS102', 1, '2023-01-14', 'Completed', 'A-', '2023-05-20'),

(9, 'CS201', 2, '2023-08-15', 'Enrolled', NULL, NULL),
(9, 'SE220', 4, '2024-08-23', 'Enrolled', NULL, NULL),

(10, 'CS202', 2, '2023-08-25', 'Completed', 'C+', '2023-12-20'),
(10, 'SE210', 4, '2024-08-25', 'Enrolled', NULL, NULL),

-- Graduate Students (IDs 11 to 15)
(11, 'CS601', 3, '2024-01-10', 'Enrolled', NULL, NULL),
(11, 'DS602', 3, '2024-01-10', 'Enrolled', NULL, NULL),

(12, 'AI603', 4, '2024-08-22', 'Completed', 'B', '2024-12-22'),
(12, 'AI610', 4, '2024-08-22', 'Completed', 'B+', '2024-12-22'),

(13, 'CN604', 5, '2025-01-14', 'Enrolled', NULL, NULL),
(13, 'BD605', 5, '2025-01-14', 'Enrolled', NULL, NULL),

(14, 'CN610', 5, '2025-01-13', 'Dropped', NULL, NULL),
(14, 'AI603', 4, '2024-08-30', 'Completed', 'A-', '2024-12-22'),

(15, 'DS602', 3, '2024-01-09', 'Completed', 'A', '2024-05-18'),
(15, 'BD605', 5, '2025-01-28', 'Enrolled', NULL, NULL);

--TeachingAssignment
INSERT INTO TeachingAssignment (FacultyID, CourseCode) VALUES
-- CS Dept (ID: 1)
(201, 'CS101'),
(207, 'CS101'),
(201, 'CS102'),
(207, 'CS102'),
(207, 'CS201'),
(201, 'CS202'),
(201, 'CS601'),

-- SE Dept (ID: 2)
(202, 'SE210'),
(208, 'SE210'),
(202, 'SE220'),
(208, 'SE220'),

-- IT Dept (ID: 3)
(203, 'IT115'),
(203, 'IT210'),
(215, 'IT210'),

-- DS Dept (ID: 4)
(204, 'DS602'),
(214, 'DS602'),
(204, 'BD605'),

-- AI Dept (ID: 6)
(206, 'AI603'),
(206, 'AI610'),
(210, 'AI610'),

-- Networks Dept (ID: 11)
(209, 'CN604'),
(213, 'CN604'),
(209, 'CN610'),

-- Data-related (Big Data, Data Mining, Cloud Computing)
(211, 'BD605'),
(211, 'DS602'),
(213, 'CN610');

--AdministrativeStaff
INSERT INTO AdministrativeStaff (StaffID, FirstName, LastName, Position, PhoneNumber, DepartmentID) VALUES
-- Computer Science (1)
(301, 'Adeel', 'Hashmi', 'Admin Officer', '03211234567', 1),
(302, 'Sadia', 'Mehmood', 'Office Clerk', '03211234568', 1),
(303, 'Kashif', 'Iqbal', 'IT Support Assistant', '03211234569', 1),

-- Software Engineering (2)
(304, 'Nimra', 'Faisal', 'Office Clerk', '03221234567', 2),
(305, 'Rizwan', 'Ali', 'Department Coordinator', '03221234568', 2),

-- Information Technology (3)
(306, 'Yasir', 'Malik', 'Department Coordinator', '03231234567', 3),
(307, 'Alina', 'Sultan', 'Admin Assistant', '03231234568', 3),

-- Data Science (4)
(308, 'Hania', 'Rasheed', 'Admin Officer', '03241234567', 4),
(309, 'Tariq', 'Nadeem', 'Office Clerk', '03241234568', 4),

-- Cyber Security (5)
(310, 'Faraz', 'Ahmed', 'Office Clerk', '03251234567', 5),
(311, 'Saima', 'Zulfiqar', 'Security Officer', '03251234568', 5),

-- Artificial Intelligence (6)
(312, 'Sidra', 'Rafiq', 'HR Assistant', '03261234567', 6),
(313, 'Usama', 'Rashid', 'Admin Officer', '03261234568', 6),

-- Mechanical Engineering (7)
(314, 'Rameez', 'Khan', 'Data Entry Operator', '03271234567', 7),
(315, 'Fizza', 'Qadeer', 'Office Clerk', '03271234568', 7),

-- Electrical Engineering (8)
(316, 'Nadia', 'Zafar', 'Department Secretary', '03281234567', 8),
(317, 'Asad', 'Saeed', 'Lab Technician', '03281234568', 8),

-- Data Science (9)
(318, 'Imran', 'Qureshi', 'Admin Officer', '03291234567', 9),
(319, 'Tania', 'Iftikhar', 'Clerk', '03291234568', 9),

-- IT Management (10)
(320, 'Zainab', 'Riaz', 'Manager', '03301234567', 10),
(321, 'Bilal', 'Younis', 'Admin Officer', '03301234568', 10),

-- Computer Networks (11)
(322, 'Ahsan', 'Latif', 'Office Clerk', '03311234567', 11),
(323, 'Rabia', 'Fayyaz', 'Support Staff', '03311234568', 11),

-- Machine Learning (12)
(324, 'Mehak', 'Jamil', 'Receptionist', '03321234567', 12),
(325, 'Omar', 'Riaz', 'Coordinator', '03321234568', 12),

-- Database Systems (13)
(326, 'Saad', 'Mehmood', 'Admin Officer', '03331234567', 13),
(327, 'Aleena', 'Fayyaz', 'Office Clerk', '03331234568', 13),

-- Robotics (14)
(328, 'Iqra', 'Younis', 'Office Clerk', '03341234567', 14),
(329, 'Jawad', 'Malik', 'Technician', '03341234568', 14),

-- Digital Forensics (15)
(330, 'Tahir', 'Naseem', 'Security Supervisor', '03351234567', 15),
(331, 'Maliha', 'Rashid', 'Data Clerk', '03351234568', 15);

--Room
INSERT INTO Room (RoomID, RoomNo, Building, Floor, Capacity)
VALUES
(401, '402', 'SEN', 4, 100),
(402, '403', 'SEN', 4, 50),
(403, '404', 'CB1', 4, 100),
(404, '405', 'CB1', 4, 50),
(405, '303A', 'CB2', 3, 100),
(406, '601', 'CB2', 6, 50),
(407, '407', 'STD', 4, 100),
(408, '408', 'STD', 4, 50),
(409, '409', 'CB2', 4, 100),
(410, '410', 'CB2', 4, 50),
(411, '307', 'CB1', 3, 100),
(412, '100', 'CB1', 1, 50),
(413, '1001', 'CB2', 10, 100),
(414, '414', 'CB2', 4, 50),
(415, '318', 'STD', 4, 100),
(416, '416', 'STD', 4, 50),
(417, '217', 'SEN', 2, 100),
(418, '506', 'CB1', 5, 50),
(419, '419', 'CB2', 4, 50),
(420, '317', 'STD', 3, 50);

--TimeTable
INSERT INTO TimeTable (TimeTableID, FacultyID, CourseCode, RoomID, Day, StartTime, EndTime)
VALUES
(1, 201, 'CS101', 401, 'Mon', '09:00', '10:30'),
(2, 201, 'CS102', 402, 'Tue', '11:00', '12:30'),
(3, 201, 'CS202', 403, 'Wed', '09:00', '10:30'),
(4, 201, 'CS601', 404, 'Thu', '10:30', '12:00'),

(5, 202, 'SE210', 405, 'Mon', '09:00', '10:30'),
(6, 202, 'SE220', 406, 'Wed', '11:00', '12:30'),

(7, 203, 'IT115', 407, 'Tue', '09:00', '10:30'),
(8, 203, 'IT210', 408, 'Thu', '09:00', '10:30'),

(9, 204, 'BD605', 409, 'Mon', '11:00', '12:30'),
(10, 204, 'DS602', 410, 'Wed', '09:00', '10:30'),

(11, 206, 'AI603', 411, 'Mon', '09:00', '10:30'),
(12, 206, 'AI610', 412, 'Tue', '09:00', '10:30'),

(13, 207, 'CS101', 413, 'Tue', '13:00', '14:30'),
(14, 207, 'CS102', 414, 'Wed', '13:00', '14:30'),
(15, 207, 'CS201', 415, 'Thu', '13:00', '14:30'),

(16, 208, 'SE210', 416, 'Fri', '09:00', '10:30'),
(17, 208, 'SE220', 417, 'Fri', '10:30', '12:00'),

(18, 209, 'CN604', 418, 'Mon', '13:00', '14:30'),
(19, 209, 'CN610', 419, 'Wed', '13:00', '14:30'),

(20, 210, 'AI610', 420, 'Thu', '09:00', '10:30'),

(21, 211, 'BD605', 401, 'Thu', '13:00', '14:30'),
(22, 211, 'DS602', 402, 'Fri', '13:00', '14:30'),

(23, 213, 'CN604', 403, 'Tue', '09:00', '10:30'),
(24, 213, 'CN610', 404, 'Thu', '11:00', '12:30'),

(25, 214, 'DS602', 405, 'Mon', '14:30', '16:00'),

(26, 215, 'IT210', 406, 'Wed', '14:30', '16:00');

--EmergencyContact
INSERT INTO EmergencyContact (PhoneNumber, RelationShip, ContactName, StudentID) VALUES
('03150001122', 'Father', 'Imran Ali', 1),
('03150001123', 'Mother', 'Nadia Ali', 1),

('03150002234', 'Father', 'Zeeshan Khan', 2),
('03150002235', 'Mother', 'Samina Khan', 2),

('03150003345', 'Brother', 'Ammar Ahmed', 3),
('03150003346', 'Uncle', 'Salman Ahmed', 3),

('03150004456', 'Father', 'Iqbal Iqbal', 4),
('03150004457', 'Mother', 'Saba Iqbal', 4),

('03150005567', 'Mother', 'Shazia Rehman', 5),
('03150005568', 'Sister', 'Laiba Rehman', 5),

('03150006678', 'Father', 'Rafiq Malik', 6),
('03150006679', 'Brother', 'Kamran Malik', 6),

('03150007789', 'Father', 'Farooq Siddiq', 7),
('03150007790', 'Uncle', 'Rashid Siddiq', 7),

('03150008890', 'Mother', 'Nighat Shahid', 8),
('03150008891', 'Sister', 'Hina Shahid', 8),

('03150009901', 'Father', 'Javed Aslam', 9),
('03150009902', 'Brother', 'Asif Javed', 9),

('03150010012', 'Mother', 'Kamal Rizvi', 10),
('03150010013', 'Father', 'Rizwan Kamal', 10),

('03150011123', 'Father', 'Hussain Bukhari', 11),
('03150011124', 'Brother', 'Faizan Hussain', 11),

('03150012234', 'Father', 'Aslam Qureshi', 12),
('03150012235', 'Mother', 'Shazia Qureshi', 12),

('03150013345', 'Uncle', 'Malik Irfan', 13),
('03150013346', 'Brother', 'Faisal Malik', 13),

('03150014456', 'Mother', 'Naveed Ayesha', 14),
('03150014457', 'Sister', 'Hiba Naveed', 14),

('03150015567', 'Father', 'Raza Butt', 15),
('03150015568', 'Uncle', 'Nasir Butt', 15);






--Creating Views For logically joined Tables

-- Student and PhoneNumber
create view Student_StudentPhone as
select st.StudentID,st.FirstName + ' ' + st.LastName as FullName, sp.PhoneNumber
from student st
inner join
StudentPhone sp
on st.StudentID = sp.StudentID

--Student and Emergency Contact
Create view Student_EmergencyContact as
select st.StudentID,st.FirstName + ' ' + st.LastName as FullName, ec.ContactName, ec.PhoneNumber, ec.relationship
from student st
inner join
EmergencyContact ec
on st.StudentID = ec.StudentID

--Student, Course, Registration, Semester
create View  Student_Course_Semeste_Reg as
select st.studentID, st.firstName + ' ' + st.LastName as Fullname, c.courseCode, c.title, c.creditHours, s.name, reg.status, reg.grade
from student st
inner join
Registration reg
on st.StudentID = reg.StudentID
inner join
course c
on c.CourseCode = reg.CourseCode
inner join
Semester s
on s.SemesterID = reg.SemesterID

--Student and GraduateStudent
create view Student_GraduateStudent as
select st.studentID, st.firstName + ' ' + st.LastName as Fullname, gs.researchArea
from student st
inner join
GraduateStudent gs
on st.studentID = gs.studentID

--Student and UndergraduateStudents
create view Student_UndergraduateStudent as
select st.studentID, st.firstName + ' ' + st.LastName as Fullname, us.ProgramLevel
from student st
inner join
UndergraduateStudent us
on st.studentID = us.studentID

--Semester, course and CourseSemester

Create view Semester_course_CourseSemester as
Select sem.name, sem.startDate, c.courseCode, c.title, c.creditHours, cs.SectionNumber
from course c
inner join
CourseSemester cs
on c.CourseCode = cs.CourseCode
inner join 
Semester sem 
on sem.SemesterID = cs.SemesterID

--Course and CoursePrequisite
Create View Course_Prerequisites as
Select c.courseCode, c.title, cp.prerequisiteCode, co.Title as PrerequisiteCourseTitle
from course c 
inner join 
CoursePrerequisite cp
on c.CourseCode = cp.CourseCode
inner join 
Course co
on co.CourseCode = cp.PrerequisiteCode

Select *from Faculty
select *from FullTimeFaculty
select *from VisitingFaculty

--Faculty and FullTime Faculty 
create View Faculty_FullTime as
select F.FacultyID, F.FirstName + ' ' + F.LastName as FullName, F.Qualification, F.Designation, ftf.Salary, ftf.WorkHours, ftf.OfficeNo
from Faculty F
inner join 
FullTimeFaculty ftf
on F.FacultyID = ftf.FacultyID


--Faculty and visiting FAculty
Create View Faculty_Visiting as
select F.FacultyID , F.FirstName + ' ' + F.LastName as FullName, F.Qualification, F.Designation, vt.ContractDuration, vt.VisitDays
from Faculty F
inner join 
VisitingFaculty vt
on F.FacultyID = vt.FacultyID

--Courses and Faculty 
Create View Course_Faculty as
Select F.FacultyID, F.firstname + ' ' + F.LastName as FullName,F.Designation,C.CourseCode, C.Title
from Course C
inner join 
TeachingAssignment TA
on C.CourseCode = TA.CourseCode
inner join
Faculty F
on F.FacultyID = TA.FacultyID

--Department and Faculty

Create View Department_Faculty as
select D.DepartmentID, D.DeptName, D.FacultyDivision, F.FirstName + ' ' + F.LastName as FullName, F.Qualification, Ft.FirstName + ' ' + Ft.lastName as DepartmentHead
from Department D
inner join 
Faculty F
on D.DepartmentID = F.DepartmentID 
inner join
Faculty Ft
on Ft.FacultyID = D.HeadID


--Administrative Staff and Department 
Create View Admin_department as
Select ADS.StaffID, D.deptName, D.departmentID, ADS.firstName + ' ' + ADS.lastName as FullName, ADS.position
from administrativeStaff ADS
inner join
Department D
on ADS.departmentID = D.DepartmentID

--Room, timetable, Course, Faculty
Create View TimeTable_Room_Course_Faculty as
Select  TT.timeTableID, C.title, F.firstName + ' ' + F.lastName as FullName,R.Building, R.RoomNo, TT.Day, cs.SectionNumber
from TimeTable TT
inner join 
course C
on TT.CourseCode = C.CourseCode
inner join
Faculty F
on TT.FacultyID = F.facultyID
inner join 
Room R
on TT.RoomID = R.RoomID
inner join 
CourseSemester cs
on C.CourseCode = cs.CourseCode	

--Department and Course
Create View Deparment_Course as
Select D.DepartmentID, D.DeptName, D.FacultyDivision, C.Title, C.creditHours, C.description
from Department D
inner join
Course C
on C.DepartmentID = D.DepartmentID

--Student And Age

Create View Student_Age as 
select  StudentID, FirstName + ' ' + LastName as FullName,DOB, Year(current_Timestamp) - year(DOB) as Age from Student




















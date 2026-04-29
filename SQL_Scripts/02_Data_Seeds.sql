USE CourseRegDB;
GO

-- 1. Departmanlar ve Binalar [cite: 93-99]
INSERT INTO DEPARTMENT (DEPARTMENT_NAME, DEPARTMENT_CODE) VALUES
('Management Information Systems', 'MIS'), ('Computer Science', 'CS'),
('Business Administration', 'BA'), ('Electrical Engineering', 'EE'), ('Mathematics', 'MATH');

INSERT INTO BUILDING (BUILDING_NAME, BUILDING_CODE, ADDRESS) VALUES
('Engineering Building', 'ENG', '123 University Ave'),
('Science Building', 'SCI', '456 Campus Road'),
('Business School', 'BUS', '789 College Street');

-- 2. Sýnýflar [cite: 100-101]
INSERT INTO ROOM (BUILDING_ID, ROOM_CODE, CAPACITY, ROOM_TYPE) VALUES
(1, '101', 50, 'Lecture Hall'), (1, '201', 30, 'Computer Lab'),
(2, '101', 60, 'Lecture Hall'), (2, '201', 25, 'Laboratory'),
(3, '101', 80, 'Auditorium');

-- 3. Öðrenciler ve Hocalar [cite: 102-109]
INSERT INTO STUDENT (STUDENT_NO, FIRST_NAME, LAST_NAME, EMAIL, DEPARTMENT_ID) VALUES
('138723018', 'Yunus', 'Aydýn', 'yunus.aydin@university.edu', 1),
('138723002', 'Furkan', 'Demirelli', 'furkan.demirelli@university.edu', 1),
('138723015', 'Ensar', 'Eriþen', 'ensar.erisen@university.edu', 1),
('202100123', 'Ahmet', 'Yýlmaz', 'ahmet.yilmaz@university.edu', 2),
('202100124', 'Ayþe', 'Kaya', 'ayse.kaya@university.edu', 3);

INSERT INTO INSTRUCTOR (FIRST_NAME, LAST_NAME, EMAIL, DEPARTMENT_ID) VALUES
('Selçuk', 'Kýran', 'selcuk.kiran@university.edu', 1), 
('Mehmet', 'Özdemir', 'mehmet.ozdemir@university.edu', 2), 
('Hakan', 'Demir', 'hakan.demir@university.edu', 3), 
('Erkan', 'Yýldýrým', 'erkan.yildirim@university.edu', 4), 
('Oðuz', 'Yavuz', 'oguz.yavuz@university.edu', 5);

-- 4. Dersler ve Ön Koþullar [cite: 110-122]
INSERT INTO COURSE (COURSE_CODE, COURSE_NAME, CREDITS, DESCRIPTION, PRIMARY_DEPARTMENT_ID) VALUES
('MIS101', 'Introduction to Information Systems', 3, 'Basic concepts of IS', 1), 
('MIS201', 'Database Management Systems', 4, 'Database design and SQL', 1),
('CS101', 'Introduction to Programming', 4, 'Programming with Python', 2), 
('CS201', 'Data Structures', 4, 'Data structures algorithms', 2),
('BA101', 'Principles of Management', 3, 'Management theories', 3), 
('BA201', 'Financial Accounting', 3, 'Accounting principles', 3),
('EE101', 'Circuit Analysis', 4, 'Basic electrical circuits', 4),  
('EE201', 'Digital Logic Design', 3, 'Logic gates', 4), 
('MATH101', 'Calculus I', 4, 'Differential calculus', 5),
('MATH201', 'Linear Algebra', 3, 'Matrices', 5);

INSERT INTO COURSE_DEPARTMENT (COURSE_ID, DEPARTMENT_ID, IS_PRIMARY) VALUES 
(1, 1, 'Y'), (2, 1, 'Y'), (3, 2, 'Y'), (4, 2, 'Y'),
(5, 3, 'Y'), (6, 3, 'Y'), (7, 4, 'Y'), (8, 4, 'Y'),
(9, 5, 'Y'), (10, 5, 'Y'), (2, 2, 'N'), (9, 1, 'N');

INSERT INTO COURSE_PREREQUISITE (COURSE_ID, PREREQ_COURSE_ID, MINIMUM_GRADE) VALUES 
(2, 1, 'CC'), (4, 3, 'CB'), (10, 9, 'CC');

-- 5. Dönemler ve Þubeler [cite: 123-133]
INSERT INTO TERM (TERM_CODE, TERM_NAME, START_DATE, END_DATE, ADD_DROP_START, ADD_DROP_END) VALUES 
('2024FALL', 'Fall 2024', '2024-09-16', '2025-01-15', '2024-09-16', '2024-10-01'),
('2025SPRING', 'Spring 2025', '2025-02-10', '2025-06-15', '2025-02-10', '2025-02-25');

INSERT INTO TIME_SLOT (DAY_OF_WEEK, START_TIME, END_TIME) VALUES 
('Monday', '09:00', '10:30'), ('Monday', '10:45', '12:15'),
('Tuesday', '09:00', '10:30'), ('Wednesday', '09:00', '10:30'), ('Thursday', '09:00', '10:30');

INSERT INTO SECTION (COURSE_ID, TERM_ID, ROOM_ID, SECTION_CODE, CAPACITY, ENROLLMENT_COUNT) VALUES
(1, 2, 1, '01', 50, 3), (2, 2, 2, '01', 30, 2), (3, 2, 3, '01', 60, 2), (5, 2, 5, '01', 80, 1);

INSERT INTO SECTION_MEETING (SECTION_ID, TIME_SLOT_ID) VALUES
(1, 1), (1, 4), (2, 2), (2, 4), (3, 3), (3, 5), (4, 1);

INSERT INTO SECTION_INSTRUCTOR (SECTION_ID, INSTRUCTOR_ID, ROLE) VALUES
(1, 1, 'Lead Instructor'), (2, 1, 'Lead Instructor'), (3, 2, 'Lead Instructor'), (4, 3, 'Lead Instructor');

-- 6. Kayýtlar ve Bekleme Listesi [cite: 134-174]
INSERT INTO ENROLLMENT (STUDENT_ID, SECTION_ID, STATUS, GRADE, ENROLL_DATE) VALUES
(1, 1, 'enrolled', 'AA', '2025-02-10'), (2, 1, 'enrolled', 'BA', '2025-02-10'),
(3, 1, 'enrolled', 'AA', '2025-02-10'), (1, 2, 'enrolled', 'BA', '2025-02-10'),
(2, 2, 'enrolled', 'BB', '2025-02-10'), (4, 3, 'enrolled', 'CB', '2025-02-10'),
(5, 4, 'enrolled', 'AA', '2025-02-10');

INSERT INTO WAITLIST (STUDENT_ID, SECTION_ID, POSITION, CREATED_AT, NOTIFIED) VALUES
(4, 1, 1, '2025-02-12 10:30:00', 'N'), (5, 1, 2, '2025-02-12 11:15:00', 'N');
GO
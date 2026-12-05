CREATE TABLE Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    programme VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    hobbies VARCHAR(255) NOT NULL,
    introduction VARCHAR(500) NOT NULL
);

INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES ('2025100101', 'Aiman Hakim bin Zulkifli', 'CS230', 'aiman.hakim@gmail.com', 'Gaming, Football, Coding', 'Undergraduate student focusing on backend Java development and database systems.');

INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES ('2025100102', 'Farah Nadia binti Rosli', 'CS230', 'farah.nadia@gmail.com', 'Sketching, Reading, Baking', 'Enjoys front-end design, clean layouts, and learning new web frameworks.');

INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES ('2025100103', 'Daniel Irfan bin Azman', 'CS240', 'daniel.irfan@gmail.com', 'Photography, Cycling, Music', 'Interested in network security, cloud tools, and troubleshooting system issues.');

INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES ('2025100104', 'Nurul Syafiqah binti Kamal', 'CS230', 'syafiqah.kamal@gmail.com', 'Badminton, Journaling, Travel', 'Passionate about software testing, structured documentation, and team projects.');

INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES ('2025100105', 'Haziq Danial bin Mohd Razak', 'CS245', 'haziq.danial@gmail.com', 'Chess, PC Building, Anime', 'Likes solving algorithmic problems and exploring enterprise web applications.');

INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES ('2025100106', 'Sofea Batrisya binti Haris', 'CS230', 'sofea.batrisya@gmail.com', 'Drawing, Swimming, Podcasting', 'Focused on user experience, interface consistency, and practical coding.');

INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction)
VALUES ('2025100107', 'Luqmanul Hakim bin Tariq', 'CS240', 'luqman.tariq@gmail.com', 'Futsal, Guitar, Video Editing', 'Eager to learn server-side programming and build reliable database-driven apps.');
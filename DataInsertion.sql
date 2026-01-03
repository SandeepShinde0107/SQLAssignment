SELECT * FROM WhatsappDB.users;
select * from calls;
select * from chats;
select * from contacts;
select * from group_members;
select * from group_messages;
select * from groupss;
select * from media;
select * from status_updates;
select * from users;

insert into users(name,phone_number, email) value("Rahul","+9186524869","rahul@gmail.com");
SELECT * FROM users WHERE phone_number = '+9186524869';
delete from users where user_id=1;
drop table users;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE status_updates;
TRUNCATE TABLE media;
TRUNCATE TABLE calls;
TRUNCATE TABLE group_messages;
TRUNCATE TABLE group_members;
TRUNCATE TABLE groupss;
TRUNCATE TABLE chats;
TRUNCATE TABLE contacts;
TRUNCATE TABLE users;

SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO users (name, phone_number, email) VALUES
('Rahul Sharma', '+919876543210', 'rahul.sharma@example.com'),
('Priya Verma', '+918765432109', 'priya.verma@example.com'),
('Amit Patel', '+917654321098', 'amit.patel@example.com'),
('Neha Singh', '+916543210987', 'neha.singh@example.com'),
('Karan Mehta', '+915432109876', 'karan.mehta@example.com');

INSERT INTO media (sender_id, receiver_id, media_type, file_path) VALUES
(1, 2, 'Image', 'uploads/image1.jpg'),
(2, 1, 'Video', 'uploads/video1.mp4'),
(3, 5, 'Audio', 'uploads/audio1.mp3'),
(4, 2, 'Document', 'uploads/doc1.pdf');

INSERT INTO status_updates (user_id, status_text, media_id) VALUES
(1, 'Starting a new project today!', 2),
(2, 'Long day but productive.', 3),
(3, 'Listening to podcasts 🎧', NULL),
(4, 'Deployment completed successfully.', 5),
(5, 'Planning a short trip!', 4);

INSERT INTO contacts (user_id, contact_id) VALUES
(1, 2),
(1, 3),
(2, 1),
(2, 4),
(3, 5);

INSERT INTO chats (sender_id, receiver_id, message) VALUES
(1, 3, 'Hey, did you check the update?'),
(3, 1, 'Yes, looks good to me!'),
(2, 4, 'Can you join the call?'),
(4, 2, 'Sure, joining in 5 mins'),
(5, 1, 'Let’s catch up later.');

INSERT INTO groupss (group_name, created_by) VALUES
('Project Alpha', 3),
('Weekend Plans', 5);

INSERT INTO group_members (group_id, user_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 2),
(2, 4),
(2, 5);

INSERT INTO group_messages (group_id, sender_id, message) VALUES
(1, 3, 'Welcome to Project Alpha 🚀'),
(1, 1, 'Glad to be part of this!'),
(1, 4, 'Let’s set milestones'),
(2, 5, 'Any plans for Saturday?'),
(2, 2, 'Thinking about a short trip');

INSERT INTO calls (caller_id, receiver_id, call_type, duration) VALUES
(1, 2, 'Audio', 120),
(2, 1, 'Video', 300),
(3, 5, 'Audio', 180),
(4, 2, 'Video', 60);
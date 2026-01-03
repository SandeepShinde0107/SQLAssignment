-- =========================================================
-- DATABASE ASSESSMENT : VALIDATION, INTEGRITY & PERFORMANCE
-- =========================================================

/* ---------------------------------------------------------
   1. USER & DATA VALIDATION CHECKS
---------------------------------------------------------- */

SELECT * FROM users;

SELECT * 
FROM users 
WHERE phone_number = '+919999888877';

SELECT 
    c.user_id,
    c.contact_id
FROM contacts c
LEFT JOIN users u 
    ON c.contact_id = u.user_id
WHERE u.user_id IS NULL;


/* ---------------------------------------------------------
   2. DATA CONSISTENCY & REFERENTIAL INTEGRITY
---------------------------------------------------------- */

SELECT 
    phone_number,
    COUNT(*) AS total
FROM users
GROUP BY phone_number
HAVING COUNT(*) > 1;

SELECT * FROM group_members;

SELECT 
    gm.group_id,
    gm.user_id
FROM group_members gm
LEFT JOIN users u 
    ON gm.user_id = u.user_id
WHERE u.user_id IS NULL;

START TRANSACTION;

DELETE FROM users WHERE user_id = 3;

SELECT * 
FROM contacts 
WHERE user_id = 3 
   OR contact_id = 3;

ROLLBACK;
COMMIT;


/* ---------------------------------------------------------
   3. INDEXING & QUERY OPTIMIZATION
---------------------------------------------------------- */

SHOW INDEXES FROM users;

CREATE INDEX idx_created_at 
ON users(created_at);


/* ---------------------------------------------------------
   4. ACID PROPERTY VERIFICATION
---------------------------------------------------------- */

START TRANSACTION;

SELECT * FROM chats;

UPDATE chats 
SET message = 'Hi there, checking transaction rollback.' 
WHERE chat_id = 2;

ROLLBACK;
COMMIT;

SELECT message 
FROM chats 
WHERE chat_id = 2;


/* ---------------------------------------------------------
   5. CRUD OPERATION TESTING
---------------------------------------------------------- */

SELECT * FROM chats;

START TRANSACTION;

INSERT INTO chats(sender_id, receiver_id, message)
VALUES (2, 4, 'temporary test message');

SELECT * 
FROM chats 
WHERE message = 'temporary test message';

START TRANSACTION;

DELETE FROM users WHERE user_id = 2;

SELECT * 
FROM chats 
WHERE sender_id = 2 
   OR receiver_id = 2;

ROLLBACK;
COMMIT;


/* ---------------------------------------------------------
   6. TRIGGERS & STORED PROCEDURES VALIDATION
---------------------------------------------------------- */

SELECT * FROM chats;

DELIMITER //

CREATE TRIGGER prevent_empty_message
BEFORE INSERT ON chats
FOR EACH ROW
BEGIN
    IF TRIM(NEW.message) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Chat message cannot be blank.';
    END IF;
END
//

DELIMITER ;

DELIMITER //

CREATE PROCEDURE insert_chat_message(
    IN p_sender_id INT,
    IN p_receiver_id INT,
    IN p_message TEXT
)
BEGIN
    IF TRIM(p_message) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Message validation failed.';
    END IF;

    INSERT INTO chats (sender_id, receiver_id, message)
    VALUES (p_sender_id, p_receiver_id, p_message);
END
//

DELIMITER ;

INSERT INTO chats (sender_id, receiver_id, message)
VALUES (3, 5, '');

INSERT INTO chats (sender_id, receiver_id, message)
VALUES (3, 5, 'All good from my side.');

CALL insert_chat_message(4, 1, '');


/* ---------------------------------------------------------
   7. RELATIONSHIP & JOIN VALIDATION
---------------------------------------------------------- */

SELECT * FROM chats;
SELECT * FROM users;

SELECT 
    c.chat_id,
    c.sender_id,
    c.receiver_id,
    c.message,
    c.sent_at
FROM chats c
LEFT JOIN users s 
    ON c.sender_id = s.user_id
LEFT JOIN users r 
    ON c.receiver_id = r.user_id
WHERE s.user_id IS NULL 
   OR r.user_id IS NULL;

SELECT 
    LEAST(sender_id, receiver_id) AS user_one,
    GREATEST(sender_id, receiver_id) AS user_two,
    MAX(sent_at) AS last_message_time
FROM chats
GROUP BY 
    LEAST(sender_id, receiver_id),
    GREATEST(sender_id, receiver_id);


/* ---------------------------------------------------------
   8. EDGE CASE & NEGATIVE TESTING
---------------------------------------------------------- */

INSERT INTO users (name, phone_number, email)
VALUES (REPEAT('X', 280), '8887776665', 'edgecase@testmail.com');

INSERT INTO calls (caller_id, receiver_id, call_type, duration)
VALUES (2, 3, 'Video', 2147483647);

INSERT INTO calls (caller_id, receiver_id, call_type, duration)
VALUES (2, 3, 'Video', 2147483648);

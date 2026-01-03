-- =====================================================
-- ADVANCED SQL SCENARIOS FOR QUERY SKILL EVALUATION
-- =====================================================

/* -----------------------------------------------------
   1. MOST ACTIVE USERS
   Goal: Identify top 5 users based on total messages
         (direct + group combined)
----------------------------------------------------- */

SELECT 
    u.user_id,
    u.name,
    COUNT(*) AS total_messages
FROM (
    SELECT sender_id FROM chats
    UNION ALL
    SELECT sender_id FROM group_messages
) AS combined_messages
JOIN users u 
    ON u.user_id = combined_messages.sender_id
GROUP BY u.user_id, u.name
ORDER BY total_messages DESC
LIMIT 5;


/* -----------------------------------------------------
   2. USERS WITH ZERO MESSAGE ACTIVITY
   Goal: Find users who never sent any message
----------------------------------------------------- */

SELECT * 
FROM users 
WHERE user_id NOT IN (
    SELECT sender_id FROM chats
    UNION
    SELECT sender_id FROM group_messages
);


/* -----------------------------------------------------
   3. LONGEST CALL PER USER
   Goal: Fetch maximum call duration per caller
----------------------------------------------------- */

SELECT * FROM calls;

SELECT 
    caller_id,
    MAX(duration) AS max_call_duration
FROM calls
GROUP BY caller_id;


/* -----------------------------------------------------
   4. INACTIVE GROUPS (LAST 30 DAYS)
   Goal: Groups with no recent messaging activity
----------------------------------------------------- */

SELECT 
    g.group_id,
    g.group_name,
    gm.last_message_time
FROM groupss g
LEFT JOIN (
    SELECT 
        group_id,
        MAX(sent_at) AS last_message_time
    FROM group_messages
    GROUP BY group_id
) gm 
    ON g.group_id = gm.group_id
WHERE gm.last_message_time IS NULL
   OR gm.last_message_time < NOW() - INTERVAL 30 DAY;


/* -----------------------------------------------------
   5. USERS ADDING THEMSELVES AS CONTACTS
   Goal: Detect invalid/self-contact entries
----------------------------------------------------- */

SELECT 
    u.user_id,
    u.name
FROM contacts c
JOIN users u 
    ON u.user_id = c.user_id
WHERE c.user_id = c.contact_id;


/* -----------------------------------------------------
   6. LAST MESSAGE BETWEEN EACH USER PAIR
   Goal: Retrieve most recent chat timestamp
----------------------------------------------------- */

SELECT 
    LEAST(sender_id, receiver_id) AS participant_one,
    GREATEST(sender_id, receiver_id) AS participant_two,
    MAX(sent_at) AS last_message_time
FROM chats
GROUP BY 
    LEAST(sender_id, receiver_id),
    GREATEST(sender_id, receiver_id);


/* -----------------------------------------------------
   7. STATUS VIEW TRACKING
   Goal: Identify users who viewed others’ status
----------------------------------------------------- */

CREATE TABLE status_views (
    status_id INT,
    viewer_id INT,
    viewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (status_id) REFERENCES status_updates(status_id) ON DELETE CASCADE,
    FOREIGN KEY (viewer_id) REFERENCES users(user_id) ON DELETE CASCADE
);

INSERT INTO status_views (status_id, viewer_id, viewed_at) VALUES
-- Status 1 viewed by users 4 and 5
(1, 4, '2025-10-15 08:20:00'),
(1, 5, '2025-10-15 08:35:00'),

-- Status 2 viewed by users 2 and 3
(2, 2, '2025-10-15 09:10:00'),
(2, 3, '2025-10-15 09:25:00'),

-- Status 3 viewed by users 1 and 5
(3, 1, '2025-10-15 10:40:00'),
(3, 5, '2025-10-15 10:50:00'),

-- Status 4 viewed by user 3
(4, 3, '2025-10-15 11:30:00'),

-- Status 5 viewed by user 2
(5, 2, '2025-10-15 12:45:00');


SELECT DISTINCT 
    v.viewer_id,
    viewer.name AS viewer_name
FROM status_views v
JOIN status_updates s 
    ON v.status_id = s.status_id
JOIN users viewer 
    ON v.viewer_id = viewer.user_id
WHERE v.viewer_id <> s.user_id;

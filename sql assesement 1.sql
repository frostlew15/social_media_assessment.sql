
-- =====================================================
-- SOCIAL MEDIA DATABASE ASSESSMENT
-- TASKS 1 TO 8
-- =====================================================


-- =====================================================
-- TASK 1: CREATE DATABASE
-- Run this command while connected to another database
-- =====================================================

CREATE DATABASE social_media_db;


-- =====================================================
-- CONNECT TO social_media_db IN pgAdmin
-- THEN RUN THE REMAINING TASKS
-- =====================================================


-- =====================================================
-- TASK 2: CREATE TABLES
-- =====================================================

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);

CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id)
        REFERENCES posts(post_id)
        ON DELETE CASCADE,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);

CREATE TABLE likes (
    like_id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id)
        REFERENCES posts(post_id)
        ON DELETE CASCADE,
    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);


-- =====================================================
-- TASK 3: INSERT SAMPLE DATA
-- =====================================================

-- Insert users

INSERT INTO users (username, email, full_name)
VALUES
('amina', 'amina@gmail.com', 'Amina Hassan'),
('brian', 'brian@gmail.com', 'Brian Otieno'),
('alex', 'alex@gmail.com', 'Alex Mwangi'),
('diana', 'diana@gmail.com', 'Diana Wanjiku'),
('kevin', 'kevin@gmail.com', 'Kevin Kamau');


-- Insert posts

INSERT INTO posts (user_id, content)
VALUES
(1, 'Welcome to my social media account!'),
(2, 'Today is a beautiful day.'),
(3, 'Learning PostgreSQL is exciting.'),
(1, 'Enjoying my weekend with friends.'),
(4, 'Technology makes life easier.'),
(2, 'Never stop learning new things.'),
(3, 'Success comes through hard work.'),
(4, 'Good morning everyone!');


-- Insert comments

INSERT INTO comments (post_id, user_id, comment_text)
VALUES
(1, 2, 'Welcome Amina!'),
(1, 3, 'Nice to see you here.'),
(2, 1, 'Absolutely beautiful!'),
(2, 4, 'Have a great day.'),
(3, 2, 'I agree with you.'),
(4, 3, 'Enjoy your weekend!'),
(5, 1, 'Technology is amazing.'),
(5, 2, 'Very informative post.'),
(6, 4, 'Keep learning!'),
(7, 1, 'Well said!');


-- Insert likes

INSERT INTO likes (post_id, user_id)
VALUES
(1, 2),
(1, 3),
(1, 4),
(2, 1),
(2, 3),
(3, 1),
(3, 2),
(3, 4),
(4, 2),
(5, 1),
(6, 3),
(7, 4);


-- =====================================================
-- TASK 4: BASIC SQL QUERIES
-- =====================================================

-- Display all users

SELECT * FROM users;


-- Display all posts

SELECT * FROM posts;


-- Display all comments

SELECT * FROM comments;


-- Find posts created by user 1

SELECT * FROM posts
WHERE user_id = 1;


-- Find usernames starting with letter a

SELECT * FROM users
WHERE username LIKE 'a%';


-- Find posts created after January 1, 2026

SELECT * FROM posts
WHERE created_at > '2026-01-01';


-- Display posts in descending date order

SELECT * FROM posts
ORDER BY created_at DESC;


-- Count all users

SELECT COUNT(*) AS total_users
FROM users;


-- Count all posts

SELECT COUNT(*) AS total_posts
FROM posts;


-- Count all comments

SELECT COUNT(*) AS total_comments
FROM comments;


-- =====================================================
-- TASK 5: JOIN QUERIES
-- =====================================================

-- Display posts with their authors

SELECT
    posts.post_id,
    users.username,
    posts.content,
    posts.created_at
FROM posts
INNER JOIN users
ON posts.user_id = users.user_id;


-- Display comments with their authors

SELECT
    comments.comment_id,
    users.username,
    comments.comment_text
FROM comments
INNER JOIN users
ON comments.user_id = users.user_id;


-- Display comments with their post content

SELECT
    comments.comment_id,
    posts.content AS post_content,
    comments.comment_text
FROM comments
INNER JOIN posts
ON comments.post_id = posts.post_id;


-- Display all posts and their comments

SELECT
    posts.post_id,
    posts.content,
    comments.comment_text
FROM posts
LEFT JOIN comments
ON posts.post_id = comments.post_id;


-- Count likes for each post

SELECT
    posts.post_id,
    posts.content,
    COUNT(likes.like_id) AS total_likes
FROM posts
LEFT JOIN likes
ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content
ORDER BY total_likes DESC;


-- Display usernames and their posts

SELECT
    users.username,
    posts.content
FROM users
INNER JOIN posts
ON users.user_id = posts.user_id;


-- =====================================================
-- TASK 6: UPDATE AND DELETE
-- =====================================================

-- Update a user's full name

UPDATE users
SET full_name = 'Amina Mohamed'
WHERE user_id = 1;


-- Update a post's content

UPDATE posts
SET content = 'Learning PostgreSQL is amazing!'
WHERE post_id = 1;


-- Delete comment number 10
-- Already executed during the assessment.
-- Uncomment only if you need to run it again.

-- DELETE FROM comments
-- WHERE comment_id = 10;


-- Delete post number 8
-- Already executed during the assessment.
-- Uncomment only if you need to run it again.

-- DELETE FROM posts
-- WHERE post_id = 8;


-- =====================================================
-- TASK 7: DATABASE MODIFICATION
-- =====================================================

-- Add bio column

ALTER TABLE users
ADD COLUMN bio TEXT;


-- Add profile picture column

ALTER TABLE users
ADD COLUMN profile_picture VARCHAR(255);


-- Increase username column size

ALTER TABLE users
ALTER COLUMN username TYPE VARCHAR(100);


-- Create an index

CREATE INDEX idx_posts_user_id
ON posts(user_id);


-- =====================================================
-- TASK 8: FINAL CHALLENGE
-- =====================================================

-- Display usernames and total posts

SELECT
    users.username,
    COUNT(posts.post_id) AS total_posts
FROM users
LEFT JOIN posts
ON users.user_id = posts.user_id
GROUP BY users.user_id, users.username
ORDER BY total_posts DESC;


-- Display the five most-liked posts

SELECT
    posts.content,
    users.username,
    COUNT(likes.like_id) AS total_likes
FROM posts
INNER JOIN users
ON posts.user_id = users.user_id
LEFT JOIN likes
ON posts.post_id = likes.post_id
GROUP BY posts.post_id, posts.content, users.username
ORDER BY total_likes DESC, posts.post_id
LIMIT 5;


-- Find users who have never created a post

SELECT
    users.user_id,
    users.username,
    users.full_name
FROM users
LEFT JOIN posts
ON users.user_id = posts.user_id
WHERE posts.post_id IS NULL;


-- Display usernames, post content and comments

SELECT
    users.username,
    posts.content,
    comments.comment_text
FROM posts
INNER JOIN users
ON posts.user_id = users.user_id
INNER JOIN comments
ON posts.post_id = comments.post_id;


-- =====================================================
-- END OF SOCIAL MEDIA DATABASE ASSESSMENT
-- =====================================================

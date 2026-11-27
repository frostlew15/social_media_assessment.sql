SELECT
    users.username,
    posts.content,
    comments.comment_text
FROM posts
INNER JOIN users
    ON posts.user_id = users.user_id
INNER JOIN comments
    ON posts.post_id = comments.post_id;
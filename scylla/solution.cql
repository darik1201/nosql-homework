CREATE KEYSPACE IF NOT EXISTS homework
    WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE homework;

CREATE TABLE IF NOT EXISTS posts_by_user (
    user_id int,
    post_id int,
    content text,
    created_at timestamp,
    username text,
    PRIMARY KEY ( user_id, created_at, post_id )
) WITH CLUSTERING ORDER BY (created_at DESC, post_id DESC);

CREATE TABLE IF NOT EXISTS posts_by_topic_date (
    topic_id int,
    post_date date,
    created_at timestamp,
    post_id int,
    user_id int,
    username text,
    PRIMARY KEY ((topic_id, post_date), created_at, post_id)
) WITH CLUSTERING ORDER BY (created_at DESC, post_id DESC);

INSERT INTO posts_by_user (user_id, post_id, content, created_at, username)
    VALUES (1, 101, 'First post', '2024-01-15 10:00:00+0000', 'alice');
INSERT INTO posts_by_user (user_id, post_id, content, created_at, username)
    VALUES (1, 102, 'Second post', '2024-01-16 12:00:00+0000', 'alice');
INSERT INTO posts_by_user (user_id, post_id, content, created_at, username)
    VALUES (1, 103, 'Third post', '2024-01-17 14:00:00+0000', 'alice');
INSERT INTO posts_by_user (user_id, post_id, content, created_at, username)
    VALUES (2, 201, 'Bob post', '2024-01-16 09:00:00+0000', 'bob');

INSERT INTO posts_by_topic_date (topic_id, post_date, created_at, post_id, user_id, username)
    VALUES (10, '2024-01-16', '2024-01-16 12:00:00+0000', 102, 1, 'alice');
INSERT INTO posts_by_topic_date (topic_id, post_date, created_at, post_id, user_id, username)
    VALUES (10, '2024-01-16', '2024-01-16 09:00:00+0000', 201, 2, 'bob');

SELECT post_id, content, created_at
FROM posts_by_user
WHERE user_id = 1;

SELECT post_id, content, created_at, username
FROM posts_by_user
WHERE user_id = 1
LIMIT 1;

SELECT post_id, content, created_at
FROM posts_by_user
WHERE user_id = 1 AND created_at > '2024-01-15 12:00:00+0000';

SELECT user_id, username, post_id, created_at
FROM posts_by_topic_date
WHERE topic_id = 10 AND post_date = '2024-01-16';
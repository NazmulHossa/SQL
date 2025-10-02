-- Active: 1736183683067@@127.0.0.1@3306@blog_post
-- Authors table
CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);

-- Posts table
CREATE TABLE posts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    content TEXT,
    author_id INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

-- Comments table
CREATE TABLE comments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    post_id INT,
    comment TEXT,
    FOREIGN KEY (post_id) REFERENCES posts(id)
);

-- Tags table
CREATE TABLE tags (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50)
);

-- Post_Tags (many-to-many between posts and tags)
CREATE TABLE post_tags (
    post_id INT,
    tag_id INT,
    FOREIGN KEY (post_id) REFERENCES posts(id),
    FOREIGN KEY (tag_id) REFERENCES tags(id)
);


SELECT * FROM posts;

SELECT posts.title, authors.name
FROM posts
JOIN authors ON posts.author_id = authors.id;

INSERT INTO authors (id, name)
VALUES (2, 'User Two');

UPDATE posts
SET title = 'Updated First Post'
WHERE id = 1;

SELECT authors.name, COUNT(posts.id) AS post_count
FROM authors
JOIN posts ON authors.id = posts.author_id
GROUP BY authors.name;

SELECT * FROM posts
ORDER BY created_at DESC;

SELECT * FROM posts
ORDER BY created_at DESC
LIMIT 2;

SELECT DISTINCT posts.*
FROM posts
JOIN comments ON posts.id = comments.post_id;

SELECT posts.title,
       GROUP_CONCAT(tags.name ORDER BY tags.name SEPARATOR ', ') AS tag_list
FROM posts
JOIN post_tags ON posts.id = post_tags.post_id
JOIN tags ON post_tags.tag_id = tags.id
GROUP BY posts.id;

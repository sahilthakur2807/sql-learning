USE practice_db;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    age INT
);

SHOW TABLES;

INSERT INTO users (name, email, age) VALUES
('Sahil', 'sahil@example.com', 22),
('Rahul', 'rahul@example.com', 25),
('Amit', 'amit@example.com', 30),
('Neha', 'neha@example.com', 21),
('Priya', 'priya@example.com', 28);


SELECT * FROM users;
SELECT * FROM users WHERE age >= 25;

SELECT name, age FROM users;
SELECT * FROM users WHERE age < 25;

SELECT age FROM users ORDER BY age DESC;

SELECT age FROM users ORDER BY age ASC;


INSERT INTO users (name, email, age) VALUES
('Sah', 'sahil@example.com', 10),
('Rah', 'rahul@example.com', 45),
('Ami', 'amit@example.com', 399),
('Neh', 'neha@example.com', 1),
('Pri', 'priya@example.com', 39);


SELECT * FROM users WHERE age > 21;
SELECT * FROM users WHERE age < 30;

SELECT * FROM users WHERE age >= 25 AND age <= 30;

SELECT * FROM users WHERE age BETWEEN 25 AND 30;

SELECT COUNT(*) AS total_users FROM users;

SELECT AVG(age) AS average_age FROM users;

SELECT MAX(age) AS oldest_user FROM users;

SELECT MIN(age) AS youngest_user FROM users;

-- LEVEL 2 DATABASE QUERIES-- 

INSERT INTO users (name, email, age) VALUES
('Sahil', 'sahil.thakur@example.com', 22);

SELECT COUNT(*) AS user_count, age FROM users GROUP BY age;

SELECT age, COUNT(*) AS user_count FROM users GROUP BY age HAVING COUNT(*) > 1;

SELECT * FROM users LIMIT 3;
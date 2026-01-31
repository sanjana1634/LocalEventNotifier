CREATE DATABASE IF NOT EXISTS local_event_db;
USE local_event_db;

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    description VARCHAR(200),
    event_date DATE,
    location VARCHAR(50)
);
USE local_event_db;
SHOW TABLES;
CREATE TABLE IF NOT EXISTS notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    event_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id)
);
SHOW TABLES;
USE local_event_db;

SHOW TABLES;
SHOW DATABASES;
SELECT * FROM users;
SELECT * FROM events;
SELECT * FROM notifications;
SELECT 
    u.name,
    u.email,
    e.title,
    e.event_date,
    e.location
FROM notifications n
JOIN users u ON n.user_id = u.user_id
JOIN events e ON n.event_id = e.event_id;






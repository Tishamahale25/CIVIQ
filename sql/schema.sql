CREATE DATABASE IF NOT EXISTS exam_portal CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE exam_portal;

CREATE TABLE IF NOT EXISTS users (
	id INT AUTO_INCREMENT PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	email VARCHAR(150) NOT NULL UNIQUE,
	password_hash VARCHAR(64) NOT NULL,
	role ENUM('USER','ADMIN') NOT NULL DEFAULT 'USER',
	email_verified BOOLEAN DEFAULT FALSE,
	otp VARCHAR(6),
	otp_expires_at DATETIME
);

CREATE TABLE IF NOT EXISTS exams (
	id INT AUTO_INCREMENT PRIMARY KEY,
	title VARCHAR(200) NOT NULL,
	description TEXT,
	duration_minutes INT NOT NULL DEFAULT 30,
	total_marks INT NOT NULL DEFAULT 0,
	created_by_user_id INT,
	FOREIGN KEY (created_by_user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS questions (
	id INT AUTO_INCREMENT PRIMARY KEY,
	exam_id INT NOT NULL,
	text TEXT NOT NULL,
	option_a VARCHAR(255) NOT NULL,
	option_b VARCHAR(255) NOT NULL,
	option_c VARCHAR(255) NOT NULL,
	option_d VARCHAR(255) NOT NULL,
	correct_option ENUM('A','B','C','D') NOT NULL,
	FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS mock_tests (
	id INT AUTO_INCREMENT PRIMARY KEY,
	exam_id INT NOT NULL,
	title VARCHAR(200) NOT NULL,
	description TEXT,
	duration_minutes INT NOT NULL DEFAULT 30,
	total_marks INT NOT NULL DEFAULT 0,
	created_by_user_id INT,
	FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE,
	FOREIGN KEY (created_by_user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS mock_test_questions (
	id INT AUTO_INCREMENT PRIMARY KEY,
	mock_test_id INT NOT NULL,
	text TEXT NOT NULL,
	option_a VARCHAR(255) NOT NULL,
	option_b VARCHAR(255) NOT NULL,
	option_c VARCHAR(255) NOT NULL,
	option_d VARCHAR(255) NOT NULL,
	correct_option ENUM('A','B','C','D') NOT NULL,
	FOREIGN KEY (mock_test_id) REFERENCES mock_tests(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS results (
	id INT AUTO_INCREMENT PRIMARY KEY,
	user_id INT NOT NULL,
	exam_id INT,
	mock_test_id INT,
	score INT NOT NULL,
	total_questions INT DEFAULT 0,
	correct_answers INT DEFAULT 0,
	wrong_answers INT DEFAULT 0,
	skipped_questions INT DEFAULT 0,
	attempted_questions INT DEFAULT 0,
	time_taken_minutes INT DEFAULT 0,
	submitted_at DATETIME NOT NULL,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
	FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE,
	FOREIGN KEY (mock_test_id) REFERENCES mock_tests(id) ON DELETE CASCADE,
	CHECK ((exam_id IS NOT NULL AND mock_test_id IS NULL) OR (exam_id IS NULL AND mock_test_id IS NOT NULL))
);

-- Seed admin
INSERT INTO users (name, email, password_hash, role)
VALUES ('Admin', 'admin@example.com', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'ADMIN')
ON DUPLICATE KEY UPDATE email = email;

-- Sample exam and questions
INSERT INTO exams (title, description, duration_minutes, total_marks)
VALUES ('Sample Java Quiz', 'Basic Java knowledge questions', 10, 3)
ON DUPLICATE KEY UPDATE title = title;

SET @exam_id = (SELECT id FROM exams WHERE title = 'Sample Java Quiz' LIMIT 1);
INSERT INTO questions (exam_id, text, option_a, option_b, option_c, option_d, correct_option)
VALUES
(@exam_id, 'What does JVM stand for?', 'Java Very Much', 'Java Virtual Machine', 'Just Virtual Machine', 'Java Vendor Machine', 'B'),
(@exam_id, 'Which keyword is used to inherit a class in Java?', 'this', 'super', 'extends', 'implements', 'C'),
(@exam_id, 'Which collection does not allow duplicates?', 'List', 'Set', 'Queue', 'Map', 'B'); 
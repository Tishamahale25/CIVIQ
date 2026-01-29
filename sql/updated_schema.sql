-- =====================================================
-- Exam Portal Database Schema - Updated Version
-- Includes: Email OTP, Mock Tests, Enhanced Results
-- =====================================================

CREATE DATABASE IF NOT EXISTS exam_portal CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE exam_portal;

-- =====================================================
-- USERS TABLE (Updated with Email Verification)
-- =====================================================
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(64) NOT NULL,
    role ENUM('USER','ADMIN') NOT NULL DEFAULT 'USER',
    email_verified BOOLEAN DEFAULT FALSE,
    otp VARCHAR(6),
    otp_expires_at DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- =====================================================
-- EXAMS TABLE
-- =====================================================
CREATE TABLE IF NOT EXISTS exams (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    duration_minutes INT NOT NULL DEFAULT 30,
    total_marks INT NOT NULL DEFAULT 0,
    created_by_user_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by_user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- =====================================================
-- QUESTIONS TABLE
-- =====================================================
CREATE TABLE IF NOT EXISTS questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    exam_id INT NOT NULL,
    text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_option ENUM('A','B','C','D') NOT NULL,
    marks INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE
);

-- =====================================================
-- MOCK TESTS TABLE (New Feature)
-- =====================================================
CREATE TABLE IF NOT EXISTS mock_tests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    exam_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    duration_minutes INT NOT NULL DEFAULT 30,
    total_marks INT NOT NULL DEFAULT 0,
    created_by_user_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE,
    FOREIGN KEY (created_by_user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- =====================================================
-- MOCK TEST QUESTIONS TABLE (New Feature)
-- =====================================================
CREATE TABLE IF NOT EXISTS mock_test_questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mock_test_id INT NOT NULL,
    text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_option ENUM('A','B','C','D') NOT NULL,
    marks INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (mock_test_id) REFERENCES mock_tests(id) ON DELETE CASCADE
);

-- =====================================================
-- RESULTS TABLE (Updated to support Mock Tests)
-- =====================================================
CREATE TABLE IF NOT EXISTS results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    exam_id INT NULL,
    mock_test_id INT NULL,
    score INT NOT NULL,
    total_questions INT DEFAULT 0,
    correct_answers INT DEFAULT 0,
    submitted_at DATETIME NOT NULL,
    time_taken_minutes INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE,
    FOREIGN KEY (mock_test_id) REFERENCES mock_tests(id) ON DELETE CASCADE,
    -- Ensure either exam_id or mock_test_id is set, but not both
    CHECK ((exam_id IS NOT NULL AND mock_test_id IS NULL) OR (exam_id IS NULL AND mock_test_id IS NOT NULL))
);

-- =====================================================
-- INDEXES FOR BETTER PERFORMANCE
-- =====================================================
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_email_verified ON users(email_verified);
CREATE INDEX idx_exams_created_by ON exams(created_by_user_id);
CREATE INDEX idx_exams_active ON exams(is_active);
CREATE INDEX idx_questions_exam_id ON questions(exam_id);
CREATE INDEX idx_mock_tests_exam_id ON mock_tests(exam_id);
CREATE INDEX idx_mock_tests_created_by ON mock_tests(created_by_user_id);
CREATE INDEX idx_mock_test_questions_mock_test_id ON mock_test_questions(mock_test_id);
CREATE INDEX idx_results_user_id ON results(user_id);
CREATE INDEX idx_results_exam_id ON results(exam_id);
CREATE INDEX idx_results_mock_test_id ON results(mock_test_id);
CREATE INDEX idx_results_submitted_at ON results(submitted_at);

-- =====================================================
-- SEED DATA
-- =====================================================

-- Insert default admin user (password: admin123)
INSERT INTO users (name, email, password_hash, role, email_verified)
VALUES ('Admin', 'admin@example.com', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'ADMIN', TRUE)
ON DUPLICATE KEY UPDATE email = email;

-- Insert sample exam
INSERT INTO exams (title, description, duration_minutes, total_marks, created_by_user_id)
VALUES ('Sample Java Quiz', 'Basic Java knowledge questions to test your understanding', 15, 3, 1)
ON DUPLICATE KEY UPDATE title = title;

-- Get the exam ID for sample questions
SET @exam_id = (SELECT id FROM exams WHERE title = 'Sample Java Quiz' LIMIT 1);

-- Insert sample questions
INSERT INTO questions (exam_id, text, option_a, option_b, option_c, option_d, correct_option, marks)
VALUES
(@exam_id, 'What does JVM stand for?', 'Java Very Much', 'Java Virtual Machine', 'Just Virtual Machine', 'Java Vendor Machine', 'B', 1),
(@exam_id, 'Which keyword is used to inherit a class in Java?', 'this', 'super', 'extends', 'implements', 'C', 1),
(@exam_id, 'Which collection does not allow duplicates?', 'List', 'Set', 'Queue', 'Map', 'B', 1),
(@exam_id, 'What is the default value of boolean variable in Java?', 'true', 'false', 'null', 'undefined', 'B', 1),
(@exam_id, 'Which method is used to start a thread in Java?', 'run()', 'start()', 'execute()', 'begin()', 'B', 1)
ON DUPLICATE KEY UPDATE text = text;

-- Insert sample mock tests
INSERT INTO mock_tests (exam_id, title, description, duration_minutes, total_marks, created_by_user_id)
VALUES
(@exam_id, 'Java Basics Mock Test 1', 'Practice test for Java fundamentals - Part 1', 10, 2, 1),
(@exam_id, 'Java Basics Mock Test 2', 'Practice test for Java fundamentals - Part 2', 10, 2, 1)
ON DUPLICATE KEY UPDATE title = title;

-- Get mock test IDs for sample questions
SET @mock_test_1_id = (SELECT id FROM mock_tests WHERE title = 'Java Basics Mock Test 1' LIMIT 1);
SET @mock_test_2_id = (SELECT id FROM mock_tests WHERE title = 'Java Basics Mock Test 2' LIMIT 1);

-- Insert sample mock test questions
INSERT INTO mock_test_questions (mock_test_id, text, option_a, option_b, option_c, option_d, correct_option, marks)
VALUES
-- Mock Test 1 Questions
(@mock_test_1_id, 'What is the size of int in Java?', '16 bits', '32 bits', '64 bits', '8 bits', 'B', 1),
(@mock_test_1_id, 'Which of the following is not a primitive data type?', 'int', 'String', 'boolean', 'char', 'B', 1),

-- Mock Test 2 Questions
(@mock_test_2_id, 'What is the parent class of all classes in Java?', 'Object', 'Class', 'Super', 'Parent', 'A', 1),
(@mock_test_2_id, 'Which keyword is used to prevent method overriding?', 'static', 'final', 'private', 'protected', 'B', 1)
ON DUPLICATE KEY UPDATE text = text;

-- =====================================================
-- VIEWS FOR COMMON QUERIES
-- =====================================================

-- View for user statistics
CREATE OR REPLACE VIEW user_stats AS
SELECT 
    u.id,
    u.name,
    u.email,
    u.role,
    u.email_verified,
    COUNT(DISTINCT r.id) as total_tests_taken,
    COALESCE(AVG(r.score), 0) as average_score,
    COALESCE(MAX(r.score), 0) as highest_score,
    COALESCE(MIN(r.score), 0) as lowest_score
FROM users u
LEFT JOIN results r ON u.id = r.user_id
GROUP BY u.id, u.name, u.email, u.role, u.email_verified;

-- View for exam statistics
CREATE OR REPLACE VIEW exam_stats AS
SELECT 
    e.id,
    e.title,
    e.description,
    e.duration_minutes,
    e.total_marks,
    COUNT(DISTINCT q.id) as total_questions,
    COUNT(DISTINCT mt.id) as total_mock_tests,
    COUNT(DISTINCT r.id) as total_attempts,
    COALESCE(AVG(r.score), 0) as average_score
FROM exams e
LEFT JOIN questions q ON e.id = q.exam_id
LEFT JOIN mock_tests mt ON e.id = mt.exam_id
LEFT JOIN results r ON e.id = r.exam_id
GROUP BY e.id, e.title, e.description, e.duration_minutes, e.total_marks;

-- =====================================================
-- STORED PROCEDURES
-- =====================================================

DELIMITER //

-- Procedure to clean up expired OTPs
CREATE PROCEDURE CleanupExpiredOTPs()
BEGIN
    UPDATE users 
    SET otp = NULL, otp_expires_at = NULL 
    WHERE otp_expires_at < NOW() AND email_verified = FALSE;
END //

-- Procedure to get user performance summary
CREATE PROCEDURE GetUserPerformanceSummary(IN user_id INT)
BEGIN
    SELECT 
        COUNT(*) as total_tests,
        AVG(score) as average_score,
        MAX(score) as highest_score,
        MIN(score) as lowest_score,
        COUNT(CASE WHEN score >= 90 THEN 1 END) as excellent_count,
        COUNT(CASE WHEN score >= 80 AND score < 90 THEN 1 END) as good_count,
        COUNT(CASE WHEN score >= 70 AND score < 80 THEN 1 END) as average_count,
        COUNT(CASE WHEN score >= 60 AND score < 70 THEN 1 END) as below_average_count,
        COUNT(CASE WHEN score < 60 THEN 1 END) as poor_count
    FROM results 
    WHERE user_id = user_id;
END //

DELIMITER ;

-- =====================================================
-- TRIGGERS
-- =====================================================

-- Trigger to update exam total_marks when questions are added/updated
DELIMITER //
CREATE TRIGGER update_exam_marks_after_question_insert
AFTER INSERT ON questions
FOR EACH ROW
BEGIN
    UPDATE exams 
    SET total_marks = (
        SELECT COALESCE(SUM(marks), 0) 
        FROM questions 
        WHERE exam_id = NEW.exam_id
    )
    WHERE id = NEW.exam_id;
END //

CREATE TRIGGER update_exam_marks_after_question_update
AFTER UPDATE ON questions
FOR EACH ROW
BEGIN
    UPDATE exams 
    SET total_marks = (
        SELECT COALESCE(SUM(marks), 0) 
        FROM questions 
        WHERE exam_id = NEW.exam_id
    )
    WHERE id = NEW.exam_id;
END //

CREATE TRIGGER update_exam_marks_after_question_delete
AFTER DELETE ON questions
FOR EACH ROW
BEGIN
    UPDATE exams 
    SET total_marks = (
        SELECT COALESCE(SUM(marks), 0) 
        FROM questions 
        WHERE exam_id = OLD.exam_id
    )
    WHERE id = OLD.exam_id;
END //

-- Trigger to update mock test total_marks when questions are added/updated
CREATE TRIGGER update_mock_test_marks_after_question_insert
AFTER INSERT ON mock_test_questions
FOR EACH ROW
BEGIN
    UPDATE mock_tests 
    SET total_marks = (
        SELECT COALESCE(SUM(marks), 0) 
        FROM mock_test_questions 
        WHERE mock_test_id = NEW.mock_test_id
    )
    WHERE id = NEW.mock_test_id;
END //

CREATE TRIGGER update_mock_test_marks_after_question_update
AFTER UPDATE ON mock_test_questions
FOR EACH ROW
BEGIN
    UPDATE mock_tests 
    SET total_marks = (
        SELECT COALESCE(SUM(marks), 0) 
        FROM mock_test_questions 
        WHERE mock_test_id = NEW.mock_test_id
    )
    WHERE id = NEW.mock_test_id;
END //

CREATE TRIGGER update_mock_test_marks_after_question_delete
AFTER DELETE ON mock_test_questions
FOR EACH ROW
BEGIN
    UPDATE mock_tests 
    SET total_marks = (
        SELECT COALESCE(SUM(marks), 0) 
        FROM mock_test_questions 
        WHERE mock_test_id = OLD.mock_test_id
    )
    WHERE id = OLD.mock_test_id;
END //

DELIMITER ;

-- =====================================================
-- FINAL SETUP
-- =====================================================

-- Create event to clean up expired OTPs daily
CREATE EVENT IF NOT EXISTS cleanup_expired_otps
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP
DO
  CALL CleanupExpiredOTPs();

-- Enable event scheduler
SET GLOBAL event_scheduler = ON;

-- =====================================================
-- VERIFICATION QUERIES
-- =====================================================

-- Verify all tables are created
SHOW TABLES;

-- Verify table structures
DESCRIBE users;
DESCRIBE exams;
DESCRIBE questions;
DESCRIBE mock_tests;
DESCRIBE mock_test_questions;
DESCRIBE results;

-- Verify sample data
SELECT 'Users' as table_name, COUNT(*) as record_count FROM users
UNION ALL
SELECT 'Exams', COUNT(*) FROM exams
UNION ALL
SELECT 'Questions', COUNT(*) FROM questions
UNION ALL
SELECT 'Mock Tests', COUNT(*) FROM mock_tests
UNION ALL
SELECT 'Mock Test Questions', COUNT(*) FROM mock_test_questions
UNION ALL
SELECT 'Results', COUNT(*) FROM results;

-- =====================================================
-- END OF SCRIPT
-- =====================================================

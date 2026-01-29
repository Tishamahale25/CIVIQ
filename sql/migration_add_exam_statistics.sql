-- Migration script to add detailed exam statistics to results table
-- Run this script to update existing database

USE exam_portal;

-- Add new columns to results table
ALTER TABLE results 
ADD COLUMN IF NOT EXISTS total_questions INT DEFAULT 0,
ADD COLUMN IF NOT EXISTS correct_answers INT DEFAULT 0,
ADD COLUMN IF NOT EXISTS wrong_answers INT DEFAULT 0,
ADD COLUMN IF NOT EXISTS skipped_questions INT DEFAULT 0,
ADD COLUMN IF NOT EXISTS attempted_questions INT DEFAULT 0,
ADD COLUMN IF NOT EXISTS time_taken_minutes INT DEFAULT 0,
ADD COLUMN IF NOT EXISTS created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Update existing results with default values
UPDATE results 
SET 
    total_questions = 10,  -- Default assumption, will be updated when new exams are taken
    correct_answers = score,  -- Assuming score represents correct answers
    wrong_answers = 10 - score,  -- Assuming 10 total questions
    skipped_questions = 0,
    attempted_questions = 10,
    time_taken_minutes = 30
WHERE total_questions = 0;

-- Add indexes for better performance
CREATE INDEX IF NOT EXISTS idx_results_user_submitted ON results(user_id, submitted_at);
CREATE INDEX IF NOT EXISTS idx_results_exam ON results(exam_id);
CREATE INDEX IF NOT EXISTS idx_results_mock_test ON results(mock_test_id);

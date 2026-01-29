package com.examportal.dao;

import com.examportal.model.Result;

import java.sql.*;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;

public class ResultDAO extends BaseDAO {
	public int create(Result result) throws SQLException {
		String sql = "INSERT INTO results (user_id, exam_id, mock_test_id, score, total_questions, correct_answers, wrong_answers, skipped_questions, attempted_questions, time_taken_minutes, submitted_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setInt(1, result.getUserId());
			if (result.getExamId() != null) {
				ps.setInt(2, result.getExamId());
				ps.setNull(3, Types.INTEGER);
			} else {
				ps.setNull(2, Types.INTEGER);
				ps.setInt(3, result.getMockTestId());
			}
			ps.setInt(4, result.getScore());
			ps.setInt(5, result.getTotalQuestions());
			ps.setInt(6, result.getCorrectAnswers());
			ps.setInt(7, result.getWrongAnswers());
			ps.setInt(8, result.getSkippedQuestions());
			ps.setInt(9, result.getAttemptedQuestions());
			ps.setInt(10, result.getTimeTakenMinutes());
			ps.setTimestamp(11, Timestamp.valueOf(result.getSubmittedAt()));
			ps.executeUpdate();
			try (ResultSet rs = ps.getGeneratedKeys()) {
				if (rs.next()) {
					return rs.getInt(1);
				}
			}
		}
		return -1;
	}

	public List<Result> findByUserId(int userId) throws SQLException {
		String sql = "SELECT id, user_id, exam_id, mock_test_id, score, total_questions, correct_answers, wrong_answers, skipped_questions, attempted_questions, time_taken_minutes, submitted_at FROM results WHERE user_id = ? ORDER BY submitted_at DESC";
		List<Result> results = new ArrayList<>();
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, userId);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					Result r = new Result();
					r.setId(rs.getInt("id"));
					r.setUserId(rs.getInt("user_id"));
					Integer examId = rs.getObject("exam_id", Integer.class);
					Integer mockTestId = rs.getObject("mock_test_id", Integer.class);
					r.setExamId(examId);
					r.setMockTestId(mockTestId);
					r.setScore(rs.getInt("score"));
					r.setTotalQuestions(rs.getInt("total_questions"));
					r.setCorrectAnswers(rs.getInt("correct_answers"));
					r.setWrongAnswers(rs.getInt("wrong_answers"));
					r.setSkippedQuestions(rs.getInt("skipped_questions"));
					r.setAttemptedQuestions(rs.getInt("attempted_questions"));
					r.setTimeTakenMinutes(rs.getInt("time_taken_minutes"));
					Timestamp ts = rs.getTimestamp("submitted_at");
					LocalDateTime ldt = ts.toInstant().atZone(ZoneId.systemDefault()).toLocalDateTime();
					r.setSubmittedAt(ldt);
					results.add(r);
				}
			}
		}
		return results;
	}
} 
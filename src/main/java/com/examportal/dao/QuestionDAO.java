package com.examportal.dao;

import com.examportal.model.Question;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuestionDAO extends BaseDAO {
	public List<Question> findByExamId(int examId) throws SQLException {
		String sql = "SELECT id, exam_id, text, option_a, option_b, option_c, option_d, correct_option FROM questions WHERE exam_id = ? ORDER BY id";
		List<Question> questions = new ArrayList<>();
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, examId);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					Question q = new Question();
					q.setId(rs.getInt("id"));
					q.setExamId(rs.getInt("exam_id"));
					q.setText(rs.getString("text"));
					q.setOptionA(rs.getString("option_a"));
					q.setOptionB(rs.getString("option_b"));
					q.setOptionC(rs.getString("option_c"));
					q.setOptionD(rs.getString("option_d"));
					q.setCorrectOption(rs.getString("correct_option"));
					questions.add(q);
				}
			}
		}
		return questions;
	}

	public Question findById(int id) throws SQLException {
		String sql = "SELECT id, exam_id, text, option_a, option_b, option_c, option_d, correct_option FROM questions WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Question q = new Question();
					q.setId(rs.getInt("id"));
					q.setExamId(rs.getInt("exam_id"));
					q.setText(rs.getString("text"));
					q.setOptionA(rs.getString("option_a"));
					q.setOptionB(rs.getString("option_b"));
					q.setOptionC(rs.getString("option_c"));
					q.setOptionD(rs.getString("option_d"));
					q.setCorrectOption(rs.getString("correct_option"));
					return q;
				}
			}
		}
		return null;
	}

	public boolean create(Question question) throws SQLException {
		String sql = "INSERT INTO questions (exam_id, text, option_a, option_b, option_c, option_d, correct_option) VALUES (?, ?, ?, ?, ?, ?, ?)";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setInt(1, question.getExamId());
			ps.setString(2, question.getText());
			ps.setString(3, question.getOptionA());
			ps.setString(4, question.getOptionB());
			ps.setString(5, question.getOptionC());
			ps.setString(6, question.getOptionD());
			ps.setString(7, question.getCorrectOption());
			
			int rowsAffected = ps.executeUpdate();
			if (rowsAffected > 0) {
				try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
					if (generatedKeys.next()) {
						question.setId(generatedKeys.getInt(1));
					}
				}
				return true;
			}
		}
		return false;
	}

	public boolean update(Question question) throws SQLException {
		String sql = "UPDATE questions SET text = ?, option_a = ?, option_b = ?, option_c = ?, option_d = ?, correct_option = ? WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, question.getText());
			ps.setString(2, question.getOptionA());
			ps.setString(3, question.getOptionB());
			ps.setString(4, question.getOptionC());
			ps.setString(5, question.getOptionD());
			ps.setString(6, question.getCorrectOption());
			ps.setInt(7, question.getId());
			
			return ps.executeUpdate() > 0;
		}
	}

	public boolean delete(int id) throws SQLException {
		String sql = "DELETE FROM questions WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			return ps.executeUpdate() > 0;
		}
	}

	public boolean deleteByExamId(int examId) throws SQLException {
		String sql = "DELETE FROM questions WHERE exam_id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, examId);
			return ps.executeUpdate() > 0;
		}
	}

	public int countByExamId(int examId) throws SQLException {
		String sql = "SELECT COUNT(*) FROM questions WHERE exam_id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, examId);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					return rs.getInt(1);
				}
			}
		}
		return 0;
	}
} 
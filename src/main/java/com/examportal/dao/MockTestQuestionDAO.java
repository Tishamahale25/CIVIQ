package com.examportal.dao;

import com.examportal.model.MockTestQuestion;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MockTestQuestionDAO extends BaseDAO {
	public List<MockTestQuestion> findByMockTestId(int mockTestId) throws SQLException {
		List<MockTestQuestion> questions = new ArrayList<>();
		String sql = "SELECT id, mock_test_id, text, option_a, option_b, option_c, option_d, correct_option FROM mock_test_questions WHERE mock_test_id = ? ORDER BY id";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, mockTestId);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					MockTestQuestion question = new MockTestQuestion();
					question.setId(rs.getInt("id"));
					question.setMockTestId(rs.getInt("mock_test_id"));
					question.setText(rs.getString("text"));
					question.setOptionA(rs.getString("option_a"));
					question.setOptionB(rs.getString("option_b"));
					question.setOptionC(rs.getString("option_c"));
					question.setOptionD(rs.getString("option_d"));
					question.setCorrectOption(rs.getString("correct_option"));
					questions.add(question);
				}
			}
		}
		return questions;
	}

	public MockTestQuestion findById(int id) throws SQLException {
		String sql = "SELECT id, mock_test_id, text, option_a, option_b, option_c, option_d, correct_option FROM mock_test_questions WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					MockTestQuestion question = new MockTestQuestion();
					question.setId(rs.getInt("id"));
					question.setMockTestId(rs.getInt("mock_test_id"));
					question.setText(rs.getString("text"));
					question.setOptionA(rs.getString("option_a"));
					question.setOptionB(rs.getString("option_b"));
					question.setOptionC(rs.getString("option_c"));
					question.setOptionD(rs.getString("option_d"));
					question.setCorrectOption(rs.getString("correct_option"));
					return question;
				}
			}
		}
		return null;
	}

	public int create(MockTestQuestion question) throws SQLException {
		String sql = "INSERT INTO mock_test_questions (mock_test_id, text, option_a, option_b, option_c, option_d, correct_option) VALUES (?, ?, ?, ?, ?, ?, ?)";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setInt(1, question.getMockTestId());
			ps.setString(2, question.getText());
			ps.setString(3, question.getOptionA());
			ps.setString(4, question.getOptionB());
			ps.setString(5, question.getOptionC());
			ps.setString(6, question.getOptionD());
			ps.setString(7, question.getCorrectOption());
			ps.executeUpdate();
			try (ResultSet rs = ps.getGeneratedKeys()) {
				if (rs.next()) {
					return rs.getInt(1);
				}
			}
		}
		return -1;
	}

	public boolean update(MockTestQuestion question) throws SQLException {
		String sql = "UPDATE mock_test_questions SET text = ?, option_a = ?, option_b = ?, option_c = ?, option_d = ?, correct_option = ? WHERE id = ?";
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
		String sql = "DELETE FROM mock_test_questions WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			return ps.executeUpdate() > 0;
		}
	}
}

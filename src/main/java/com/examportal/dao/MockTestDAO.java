package com.examportal.dao;

import com.examportal.model.MockTest;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MockTestDAO extends BaseDAO {
	public List<MockTest> findByExamId(int examId) throws SQLException {
		List<MockTest> mockTests = new ArrayList<>();
		String sql = "SELECT id, exam_id, title, description, duration_minutes, total_marks, created_by_user_id FROM mock_tests WHERE exam_id = ? ORDER BY id";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, examId);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					MockTest mockTest = new MockTest();
					mockTest.setId(rs.getInt("id"));
					mockTest.setExamId(rs.getInt("exam_id"));
					mockTest.setTitle(rs.getString("title"));
					mockTest.setDescription(rs.getString("description"));
					mockTest.setDurationMinutes(rs.getInt("duration_minutes"));
					mockTest.setTotalMarks(rs.getInt("total_marks"));
					mockTest.setCreatedByUserId(rs.getInt("created_by_user_id"));
					mockTests.add(mockTest);
				}
			}
		}
		return mockTests;
	}

	public MockTest findById(int id) throws SQLException {
		String sql = "SELECT id, exam_id, title, description, duration_minutes, total_marks, created_by_user_id FROM mock_tests WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					MockTest mockTest = new MockTest();
					mockTest.setId(rs.getInt("id"));
					mockTest.setExamId(rs.getInt("exam_id"));
					mockTest.setTitle(rs.getString("title"));
					mockTest.setDescription(rs.getString("description"));
					mockTest.setDurationMinutes(rs.getInt("duration_minutes"));
					mockTest.setTotalMarks(rs.getInt("total_marks"));
					mockTest.setCreatedByUserId(rs.getInt("created_by_user_id"));
					return mockTest;
				}
			}
		}
		return null;
	}

	public int create(MockTest mockTest) throws SQLException {
		String sql = "INSERT INTO mock_tests (exam_id, title, description, duration_minutes, total_marks, created_by_user_id) VALUES (?, ?, ?, ?, ?, ?)";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setInt(1, mockTest.getExamId());
			ps.setString(2, mockTest.getTitle());
			ps.setString(3, mockTest.getDescription());
			ps.setInt(4, mockTest.getDurationMinutes());
			ps.setInt(5, mockTest.getTotalMarks());
			ps.setInt(6, mockTest.getCreatedByUserId());
			ps.executeUpdate();
			try (ResultSet rs = ps.getGeneratedKeys()) {
				if (rs.next()) {
					return rs.getInt(1);
				}
			}
		}
		return -1;
	}

	public boolean update(MockTest mockTest) throws SQLException {
		String sql = "UPDATE mock_tests SET title = ?, description = ?, duration_minutes = ?, total_marks = ? WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, mockTest.getTitle());
			ps.setString(2, mockTest.getDescription());
			ps.setInt(3, mockTest.getDurationMinutes());
			ps.setInt(4, mockTest.getTotalMarks());
			ps.setInt(5, mockTest.getId());
			return ps.executeUpdate() > 0;
		}
	}

	public boolean delete(int id) throws SQLException {
		String sql = "DELETE FROM mock_tests WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			return ps.executeUpdate() > 0;
		}
	}
}

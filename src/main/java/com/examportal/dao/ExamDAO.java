package com.examportal.dao;

import com.examportal.model.Exam;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ExamDAO extends BaseDAO {
	public List<Exam> findAll() throws SQLException {
		String sql = "SELECT id, title, description, duration_minutes, total_marks, created_by_user_id FROM exams ORDER BY id DESC";
		List<Exam> exams = new ArrayList<>();
		try (Connection conn = getConnection(); Statement st = conn.createStatement(); ResultSet rs = st.executeQuery(sql)) {
			while (rs.next()) {
				Exam e = new Exam();
				e.setId(rs.getInt("id"));
				e.setTitle(rs.getString("title"));
				e.setDescription(rs.getString("description"));
				e.setDurationMinutes(rs.getInt("duration_minutes"));
				e.setTotalMarks(rs.getInt("total_marks"));
				e.setCreatedByUserId(rs.getInt("created_by_user_id"));
				exams.add(e);
			}
		}
		return exams;
	}

	public Exam findById(int id) throws SQLException {
		String sql = "SELECT id, title, description, duration_minutes, total_marks, created_by_user_id FROM exams WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Exam e = new Exam();
					e.setId(rs.getInt("id"));
					e.setTitle(rs.getString("title"));
					e.setDescription(rs.getString("description"));
					e.setDurationMinutes(rs.getInt("duration_minutes"));
					e.setTotalMarks(rs.getInt("total_marks"));
					e.setCreatedByUserId(rs.getInt("created_by_user_id"));
					return e;
				}
			}
		}
		return null;
	}

	public boolean create(Exam exam) throws SQLException {
		String sql = "INSERT INTO exams (title, description, duration_minutes, total_marks, created_by_user_id) VALUES (?, ?, ?, ?, ?)";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, exam.getTitle());
			ps.setString(2, exam.getDescription());
			ps.setInt(3, exam.getDurationMinutes());
			ps.setInt(4, exam.getTotalMarks());
			ps.setInt(5, exam.getCreatedByUserId());
			
			int rowsAffected = ps.executeUpdate();
			if (rowsAffected > 0) {
				try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
					if (generatedKeys.next()) {
						exam.setId(generatedKeys.getInt(1));
					}
				}
				return true;
			}
		}
		return false;
	}

	public boolean update(Exam exam) throws SQLException {
		String sql = "UPDATE exams SET title = ?, description = ?, duration_minutes = ?, total_marks = ? WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, exam.getTitle());
			ps.setString(2, exam.getDescription());
			ps.setInt(3, exam.getDurationMinutes());
			ps.setInt(4, exam.getTotalMarks());
			ps.setInt(5, exam.getId());
			
			return ps.executeUpdate() > 0;
		}
	}

	public boolean delete(int id) throws SQLException {
		String sql = "DELETE FROM exams WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			return ps.executeUpdate() > 0;
		}
	}
} 
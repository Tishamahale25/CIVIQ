package com.examportal.dao;

import com.examportal.model.User;

import java.sql.*;
import java.time.LocalDateTime;

public class UserDAO extends BaseDAO {
	public User findByEmail(String email) throws SQLException {
		String sql = "SELECT id, name, email, password_hash, role, email_verified, otp, otp_expires_at FROM users WHERE email = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, email);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					User user = new User();
					user.setId(rs.getInt("id"));
					user.setName(rs.getString("name"));
					user.setEmail(rs.getString("email"));
					user.setPasswordHash(rs.getString("password_hash"));
					user.setRole(rs.getString("role"));
					user.setEmailVerified(rs.getBoolean("email_verified"));
					user.setOtp(rs.getString("otp"));
					Timestamp otpExpires = rs.getTimestamp("otp_expires_at");
					if (otpExpires != null) {
						user.setOtpExpiresAt(otpExpires.toLocalDateTime());
					}
					return user;
				}
			}
		}
		return null;
	}

	public User findById(int id) throws SQLException {
		String sql = "SELECT id, name, email, password_hash, role, email_verified, otp, otp_expires_at FROM users WHERE id = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					User user = new User();
					user.setId(rs.getInt("id"));
					user.setName(rs.getString("name"));
					user.setEmail(rs.getString("email"));
					user.setPasswordHash(rs.getString("password_hash"));
					user.setRole(rs.getString("role"));
					user.setEmailVerified(rs.getBoolean("email_verified"));
					user.setOtp(rs.getString("otp"));
					Timestamp otpExpires = rs.getTimestamp("otp_expires_at");
					if (otpExpires != null) {
						user.setOtpExpiresAt(otpExpires.toLocalDateTime());
					}
					return user;
				}
			}
		}
		return null;
	}

	public int create(User user) throws SQLException {
		String sql = "INSERT INTO users (name, email, password_hash, role, email_verified, otp, otp_expires_at) VALUES (?, ?, ?, ?, ?, ?, ?)";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPasswordHash());
			ps.setString(4, user.getRole());
			ps.setBoolean(5, user.isEmailVerified());
			ps.setString(6, user.getOtp());
			if (user.getOtpExpiresAt() != null) {
				ps.setTimestamp(7, Timestamp.valueOf(user.getOtpExpiresAt()));
			} else {
				ps.setTimestamp(7, null);
			}
			ps.executeUpdate();
			try (ResultSet rs = ps.getGeneratedKeys()) {
				if (rs.next()) {
					return rs.getInt(1);
				}
			}
		}
		return -1;
	}

	public boolean updateOTP(String email, String otp, LocalDateTime expiresAt) throws SQLException {
		String sql = "UPDATE users SET otp = ?, otp_expires_at = ? WHERE email = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, otp);
			ps.setTimestamp(2, Timestamp.valueOf(expiresAt));
			ps.setString(3, email);
			return ps.executeUpdate() > 0;
		}
	}

	public boolean verifyEmail(String email) throws SQLException {
		String sql = "UPDATE users SET email_verified = TRUE, otp = NULL, otp_expires_at = NULL WHERE email = ?";
		try (Connection conn = getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, email);
			return ps.executeUpdate() > 0;
		}
	}
} 
package com.examportal.model;

import java.time.LocalDateTime;

public class User {
	private int id;
	private String name;
	private String email;
	private String passwordHash;
	private String role; // USER or ADMIN
	private boolean emailVerified;
	private String otp;
	private LocalDateTime otpExpiresAt;

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	public String getName() { return name; }
	public void setName(String name) { this.name = name; }
	public String getEmail() { return email; }
	public void setEmail(String email) { this.email = email; }
	public String getPasswordHash() { return passwordHash; }
	public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }
	public String getRole() { return role; }
	public void setRole(String role) { this.role = role; }
	public boolean isEmailVerified() { return emailVerified; }
	public void setEmailVerified(boolean emailVerified) { this.emailVerified = emailVerified; }
	public String getOtp() { return otp; }
	public void setOtp(String otp) { this.otp = otp; }
	public LocalDateTime getOtpExpiresAt() { return otpExpiresAt; }
	public void setOtpExpiresAt(LocalDateTime otpExpiresAt) { this.otpExpiresAt = otpExpiresAt; }
} 
package com.examportal.model;

public class MockTest {
	private int id;
	private int examId;
	private String title;
	private String description;
	private int durationMinutes;
	private int totalMarks;
	private int createdByUserId;

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	public int getExamId() { return examId; }
	public void setExamId(int examId) { this.examId = examId; }
	public String getTitle() { return title; }
	public void setTitle(String title) { this.title = title; }
	public String getDescription() { return description; }
	public void setDescription(String description) { this.description = description; }
	public int getDurationMinutes() { return durationMinutes; }
	public void setDurationMinutes(int durationMinutes) { this.durationMinutes = durationMinutes; }
	public int getTotalMarks() { return totalMarks; }
	public void setTotalMarks(int totalMarks) { this.totalMarks = totalMarks; }
	public int getCreatedByUserId() { return createdByUserId; }
	public void setCreatedByUserId(int createdByUserId) { this.createdByUserId = createdByUserId; }
}

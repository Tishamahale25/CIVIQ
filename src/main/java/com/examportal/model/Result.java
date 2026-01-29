package com.examportal.model;

import java.time.LocalDateTime;

public class Result {
	private int id;
	private int userId;
	private Integer examId;
	private Integer mockTestId;
	private int score;
	private int totalQuestions;
	private int correctAnswers;
	private int wrongAnswers;
	private int skippedQuestions;
	private int attemptedQuestions;
	private int timeTakenMinutes;
	private LocalDateTime submittedAt;

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	public int getUserId() { return userId; }
	public void setUserId(int userId) { this.userId = userId; }
	public Integer getExamId() { return examId; }
	public void setExamId(Integer examId) { this.examId = examId; }
	public Integer getMockTestId() { return mockTestId; }
	public void setMockTestId(Integer mockTestId) { this.mockTestId = mockTestId; }
	public int getScore() { return score; }
	public void setScore(int score) { this.score = score; }
	public int getTotalQuestions() { return totalQuestions; }
	public void setTotalQuestions(int totalQuestions) { this.totalQuestions = totalQuestions; }
	public int getCorrectAnswers() { return correctAnswers; }
	public void setCorrectAnswers(int correctAnswers) { this.correctAnswers = correctAnswers; }
	public int getWrongAnswers() { return wrongAnswers; }
	public void setWrongAnswers(int wrongAnswers) { this.wrongAnswers = wrongAnswers; }
	public int getSkippedQuestions() { return skippedQuestions; }
	public void setSkippedQuestions(int skippedQuestions) { this.skippedQuestions = skippedQuestions; }
	public int getAttemptedQuestions() { return attemptedQuestions; }
	public void setAttemptedQuestions(int attemptedQuestions) { this.attemptedQuestions = attemptedQuestions; }
	public int getTimeTakenMinutes() { return timeTakenMinutes; }
	public void setTimeTakenMinutes(int timeTakenMinutes) { this.timeTakenMinutes = timeTakenMinutes; }
	public LocalDateTime getSubmittedAt() { return submittedAt; }
	public void setSubmittedAt(LocalDateTime submittedAt) { this.submittedAt = submittedAt; }
} 
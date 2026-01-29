package com.examportal.model;

public class Question {
	private int id;
	private int examId;
	private String text;
	private String optionA;
	private String optionB;
	private String optionC;
	private String optionD;
	private String correctOption; // A/B/C/D

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	public int getExamId() { return examId; }
	public void setExamId(int examId) { this.examId = examId; }
	public String getText() { return text; }
	public void setText(String text) { this.text = text; }
	public String getOptionA() { return optionA; }
	public void setOptionA(String optionA) { this.optionA = optionA; }
	public String getOptionB() { return optionB; }
	public void setOptionB(String optionB) { this.optionB = optionB; }
	public String getOptionC() { return optionC; }
	public void setOptionC(String optionC) { this.optionC = optionC; }
	public String getOptionD() { return optionD; }
	public void setOptionD(String optionD) { this.optionD = optionD; }
	public String getCorrectOption() { return correctOption; }
	public void setCorrectOption(String correctOption) { this.correctOption = correctOption; }
} 
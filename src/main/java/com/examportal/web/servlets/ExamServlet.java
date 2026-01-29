package com.examportal.web.servlets;

import com.examportal.dao.ExamDAO;
import com.examportal.dao.QuestionDAO;
import com.examportal.dao.ResultDAO;
import com.examportal.model.Exam;
import com.examportal.model.Question;
import com.examportal.model.Result;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet(name = "ExamServlet", urlPatterns = "/exam")
public class ExamServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null) {
			resp.sendRedirect(req.getContextPath() + "/login.jsp");
			return;
		}
		String idParam = req.getParameter("id");
		if (idParam == null) {
			resp.sendRedirect(req.getContextPath() + "/user/dashboard");
			return;
		}
		int examId = Integer.parseInt(idParam);
		ExamDAO examDAO = new ExamDAO();
		QuestionDAO questionDAO = new QuestionDAO();
		try {
			Exam exam = examDAO.findById(examId);
			List<Question> questions = questionDAO.findByExamId(examId);
			req.setAttribute("exam", exam);
			req.setAttribute("questions", questions);
			req.getRequestDispatcher("/WEB-INF/views/exam.jsp").forward(req, resp);
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null) {
			resp.sendRedirect(req.getContextPath() + "/login.jsp");
			return;
		}
		int userId = (int) session.getAttribute("userId");
		int examId = Integer.parseInt(req.getParameter("examId"));
		QuestionDAO questionDAO = new QuestionDAO();
		ResultDAO resultDAO = new ResultDAO();
		try {
			List<Question> questions = questionDAO.findByExamId(examId);
			int totalQuestions = questions.size();
			int correctAnswers = 0;
			int wrongAnswers = 0;
			int attemptedQuestions = 0;
			int skippedQuestions = 0;
			
			for (Question q : questions) {
				String ans = req.getParameter("q_" + q.getId());
				if (ans != null && !ans.isEmpty()) {
					attemptedQuestions++;
					if (ans.equalsIgnoreCase(q.getCorrectOption())) {
						correctAnswers++;
					} else {
						wrongAnswers++;
					}
				} else {
					skippedQuestions++;
				}
			}
			
			// Calculate percentage score
			int percentageScore = totalQuestions > 0 ? (correctAnswers * 100) / totalQuestions : 0;
			ExamDAO examDAO = new ExamDAO();
			// Get exam duration for time calculation (assuming 30 minutes default)
			Exam exam = examDAO.findById(examId);
			int examDuration = exam != null ? exam.getDurationMinutes() : 30;
			
			Result r = new Result();
			r.setUserId(userId);
			r.setExamId(examId);
			r.setScore(percentageScore);
			r.setTotalQuestions(totalQuestions);
			r.setCorrectAnswers(correctAnswers);
			r.setWrongAnswers(wrongAnswers);
			r.setSkippedQuestions(skippedQuestions);
			r.setAttemptedQuestions(attemptedQuestions);
			r.setTimeTakenMinutes(examDuration); // This could be calculated from actual time taken
			r.setSubmittedAt(LocalDateTime.now());
			resultDAO.create(r);
			resp.sendRedirect(req.getContextPath() + "/user/dashboard?submitted=1&score=" + percentageScore);
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}
} 
package com.examportal.web.servlets;

import com.examportal.dao.MockTestDAO;
import com.examportal.dao.MockTestQuestionDAO;
import com.examportal.dao.ResultDAO;
import com.examportal.model.MockTest;
import com.examportal.model.MockTestQuestion;
import com.examportal.model.Result;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "TakeMockTestServlet", urlPatterns = "/take-mock-test")
public class TakeMockTestServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null) {
			resp.sendRedirect(req.getContextPath() + "/login.jsp");
			return;
		}

		String mockTestIdStr = req.getParameter("mockTestId");
		if (mockTestIdStr == null || mockTestIdStr.isEmpty()) {
			resp.sendRedirect(req.getContextPath() + "/user/dashboard");
			return;
		}

		try {
			int mockTestId = Integer.parseInt(mockTestIdStr);
			MockTestDAO mockTestDAO = new MockTestDAO();
			MockTestQuestionDAO questionDAO = new MockTestQuestionDAO();
			
			MockTest mockTest = mockTestDAO.findById(mockTestId);
			if (mockTest == null) {
				resp.sendRedirect(req.getContextPath() + "/user/dashboard?error=Mock test not found");
				return;
			}
			
			List<MockTestQuestion> questions = questionDAO.findByMockTestId(mockTestId);
			if (questions.isEmpty()) {
				resp.sendRedirect(req.getContextPath() + "/user/dashboard?error=No questions available for this mock test");
				return;
			}
			
			req.setAttribute("mockTest", mockTest);
			req.setAttribute("questions", questions);
			req.getRequestDispatcher("/WEB-INF/views/mock-test-exam.jsp").forward(req, resp);
		} catch (NumberFormatException | SQLException e) {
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
		int mockTestId = Integer.parseInt(req.getParameter("mockTestId"));
		
		MockTestQuestionDAO questionDAO = new MockTestQuestionDAO();
		ResultDAO resultDAO = new ResultDAO();
		
		try {
			List<MockTestQuestion> questions = questionDAO.findByMockTestId(mockTestId);
			int totalQuestions = questions.size();
			int correctAnswers = 0;
			int wrongAnswers = 0;
			int attemptedQuestions = 0;
			int skippedQuestions = 0;
			
			for (MockTestQuestion q : questions) {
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
			MockTestDAO mockTestDAO = new MockTestDAO();
			// Get mock test duration for time calculation
			MockTest mockTest = mockTestDAO.findById(mockTestId);
			int mockTestDuration = mockTest != null ? mockTest.getDurationMinutes() : 30;
			
			Result result = new Result();
			result.setUserId(userId);
			result.setMockTestId(mockTestId);
			result.setScore(percentageScore);
			result.setTotalQuestions(totalQuestions);
			result.setCorrectAnswers(correctAnswers);
			result.setWrongAnswers(wrongAnswers);
			result.setSkippedQuestions(skippedQuestions);
			result.setAttemptedQuestions(attemptedQuestions);
			result.setTimeTakenMinutes(mockTestDuration);
			result.setSubmittedAt(java.time.LocalDateTime.now());
			resultDAO.create(result);
			
			resp.sendRedirect(req.getContextPath() + "/user/dashboard?submitted=1&score=" + percentageScore);
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}
}
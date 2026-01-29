package com.examportal.web.servlets;

import com.examportal.dao.ExamDAO;
import com.examportal.dao.QuestionDAO;
import com.examportal.model.Exam;
import com.examportal.model.Question;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "QuestionManagementServlet", urlPatterns = {"/admin/questions/*"})
public class QuestionManagementServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
			resp.sendRedirect(req.getContextPath() + "/login.jsp");
			return;
		}

		String pathInfo = req.getPathInfo();
		QuestionDAO questionDAO = new QuestionDAO();
		ExamDAO examDAO = new ExamDAO();

		try {
			if (pathInfo == null || pathInfo.equals("/")) {
				// Show all questions for a specific exam
				String examIdParam = req.getParameter("examId");
				if (examIdParam == null) {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Exam ID required");
					return;
				}
				
				int examId = Integer.parseInt(examIdParam);
				Exam exam = examDAO.findById(examId);
				if (exam == null) {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Exam not found");
					return;
				}
				
				List<Question> questions = questionDAO.findByExamId(examId);
				req.setAttribute("exam", exam);
				req.setAttribute("questions", questions);
				req.getRequestDispatcher("/WEB-INF/views/question-list.jsp").forward(req, resp);
				
			} else if (pathInfo.equals("/create")) {
				// Show create question form
				String examIdParam = req.getParameter("examId");
				if (examIdParam == null) {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Exam ID required");
					return;
				}
				
				int examId = Integer.parseInt(examIdParam);
				Exam exam = examDAO.findById(examId);
				if (exam == null) {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Exam not found");
					return;
				}
				
				req.setAttribute("exam", exam);
				req.getRequestDispatcher("/WEB-INF/views/create-question.jsp").forward(req, resp);
				
			} else if (pathInfo.startsWith("/edit/")) {
				// Show edit question form
				int questionId = Integer.parseInt(pathInfo.substring(6));
				Question question = questionDAO.findById(questionId);
				if (question != null) {
					Exam exam = examDAO.findById(question.getExamId());
					req.setAttribute("question", question);
					req.setAttribute("exam", exam);
					req.getRequestDispatcher("/WEB-INF/views/edit-question.jsp").forward(req, resp);
				} else {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Question not found");
				}
				
			} else if (pathInfo.startsWith("/delete/")) {
				// Delete question
				int questionId = Integer.parseInt(pathInfo.substring(8));
				Question question = questionDAO.findById(questionId);
				if (question != null) {
					boolean deleted = questionDAO.delete(questionId);
					if (deleted) {
						resp.sendRedirect(req.getContextPath() + "/admin/questions?examId=" + question.getExamId() + "&success=Question deleted successfully");
					} else {
						resp.sendRedirect(req.getContextPath() + "/admin/questions?examId=" + question.getExamId() + "&error=Failed to delete question");
					}
				} else {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Question not found");
				}
			}
		} catch (SQLException e) {
			throw new ServletException(e);
		} catch (NumberFormatException e) {
			resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Invalid ID");
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
			resp.sendRedirect(req.getContextPath() + "/login.jsp");
			return;
		}

		String pathInfo = req.getPathInfo();
		QuestionDAO questionDAO = new QuestionDAO();

		try {
			if (pathInfo == null || pathInfo.equals("/")) {
				// Create new question
				Question question = new Question();
				question.setExamId(Integer.parseInt(req.getParameter("examId")));
				question.setText(req.getParameter("text"));
				question.setOptionA(req.getParameter("optionA"));
				question.setOptionB(req.getParameter("optionB"));
				question.setOptionC(req.getParameter("optionC"));
				question.setOptionD(req.getParameter("optionD"));
				question.setCorrectOption(req.getParameter("correctOption"));

				boolean created = questionDAO.create(question);
				if (created) {
					resp.sendRedirect(req.getContextPath() + "/admin/questions?examId=" + question.getExamId() + "&success=Question created successfully");
				} else {
					resp.sendRedirect(req.getContextPath() + "/admin/questions/create?examId=" + question.getExamId() + "&error=Failed to create question");
				}
				
			} else if (pathInfo.startsWith("/edit/")) {
				// Update question
				int questionId = Integer.parseInt(pathInfo.substring(6));
				Question question = new Question();
				question.setId(questionId);
				question.setExamId(Integer.parseInt(req.getParameter("examId")));
				question.setText(req.getParameter("text"));
				question.setOptionA(req.getParameter("optionA"));
				question.setOptionB(req.getParameter("optionB"));
				question.setOptionC(req.getParameter("optionC"));
				question.setOptionD(req.getParameter("optionD"));
				question.setCorrectOption(req.getParameter("correctOption"));

				boolean updated = questionDAO.update(question);
				if (updated) {
					resp.sendRedirect(req.getContextPath() + "/admin/questions?examId=" + question.getExamId() + "&success=Question updated successfully");
				} else {
					resp.sendRedirect(req.getContextPath() + "/admin/questions/edit/" + questionId + "?error=Failed to update question");
				}
			}
		} catch (SQLException e) {
			throw new ServletException(e);
		} catch (NumberFormatException e) {
			resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Invalid input data");
		}
	}
}

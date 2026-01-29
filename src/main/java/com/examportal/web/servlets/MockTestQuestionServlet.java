package com.examportal.web.servlets;

import com.examportal.dao.MockTestDAO;
import com.examportal.dao.MockTestQuestionDAO;
import com.examportal.model.MockTest;
import com.examportal.model.MockTestQuestion;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "MockTestQuestionServlet", urlPatterns = "/mock-test-questions")
public class MockTestQuestionServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userRole") == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
			resp.sendRedirect("/exam-portal/login.jsp");
			return;
		}

		String mockTestIdStr = req.getParameter("mockTestId");
		if (mockTestIdStr == null || mockTestIdStr.isEmpty()) {
			resp.sendRedirect("/exam-portal/admin/dashboard");
			return;
		}

		try {
			int mockTestId = Integer.parseInt(mockTestIdStr);
			MockTestDAO mockTestDAO = new MockTestDAO();
			MockTestQuestionDAO questionDAO = new MockTestQuestionDAO();
			
			MockTest mockTest = mockTestDAO.findById(mockTestId);
			if (mockTest == null) {
				resp.sendRedirect("/exam-portal/admin/dashboard");
				return;
			}
			
			List<MockTestQuestion> questions = questionDAO.findByMockTestId(mockTestId);
			
			req.setAttribute("mockTest", mockTest);
			req.setAttribute("questions", questions);
			req.getRequestDispatcher("/WEB-INF/views/mock-test-question-list.jsp").forward(req, resp);
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userRole") == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
			resp.sendRedirect("/exam-portal/login.jsp");
			return;
		}

		String action = req.getParameter("action");
		if ("create".equals(action)) {
			createQuestion(req, resp);
		} else if ("update".equals(action)) {
			updateQuestion(req, resp);
		} else if ("delete".equals(action)) {
			deleteQuestion(req, resp);
		}
	}

	private void createQuestion(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String mockTestIdStr = req.getParameter("mockTestId");
		String text = req.getParameter("text");
		String optionA = req.getParameter("optionA");
		String optionB = req.getParameter("optionB");
		String optionC = req.getParameter("optionC");
		String optionD = req.getParameter("optionD");
		String correctOption = req.getParameter("correctOption");
		String marksStr = req.getParameter("marks");

		if (mockTestIdStr == null || text == null || optionA == null || optionB == null || 
			optionC == null || optionD == null || correctOption == null || marksStr == null ||
			mockTestIdStr.isEmpty() || text.isEmpty() || optionA.isEmpty() || optionB.isEmpty() ||
			optionC.isEmpty() || optionD.isEmpty() || correctOption.isEmpty() || marksStr.isEmpty()) {
			req.setAttribute("error", "All fields are required");
			req.getRequestDispatcher("/WEB-INF/views/create-mock-test-question.jsp").forward(req, resp);
			return;
		}

		try {
			int mockTestId = Integer.parseInt(mockTestIdStr);
			int marks = Integer.parseInt(marksStr);

			MockTestQuestion question = new MockTestQuestion();
			question.setMockTestId(mockTestId);
			question.setText(text);
			question.setOptionA(optionA);
			question.setOptionB(optionB);
			question.setOptionC(optionC);
			question.setOptionD(optionD);
			question.setCorrectOption(correctOption);

			MockTestQuestionDAO questionDAO = new MockTestQuestionDAO();
			int id = questionDAO.create(question);
			if (id > 0) {
				resp.sendRedirect("/exam-portal/mock-test-questions?mockTestId=" + mockTestId + "&created=1");
			} else {
				req.setAttribute("error", "Failed to create question");
				req.getRequestDispatcher("/WEB-INF/views/create-mock-test-question.jsp").forward(req, resp);
			}
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}

	private void updateQuestion(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String idStr = req.getParameter("id");
		String text = req.getParameter("text");
		String optionA = req.getParameter("optionA");
		String optionB = req.getParameter("optionB");
		String optionC = req.getParameter("optionC");
		String optionD = req.getParameter("optionD");
		String correctOption = req.getParameter("correctOption");
		String marksStr = req.getParameter("marks");

		if (idStr == null || text == null || optionA == null || optionB == null || 
			optionC == null || optionD == null || correctOption == null || marksStr == null ||
			idStr.isEmpty() || text.isEmpty() || optionA.isEmpty() || optionB.isEmpty() ||
			optionC.isEmpty() || optionD.isEmpty() || correctOption.isEmpty() || marksStr.isEmpty()) {
			req.setAttribute("error", "All fields are required");
			req.getRequestDispatcher("/WEB-INF/views/edit-mock-test-question.jsp").forward(req, resp);
			return;
		}

		try {
			int id = Integer.parseInt(idStr);
			int marks = Integer.parseInt(marksStr);

			MockTestQuestion question = new MockTestQuestion();
			question.setId(id);
			question.setText(text);
			question.setOptionA(optionA);
			question.setOptionB(optionB);
			question.setOptionC(optionC);
			question.setOptionD(optionD);
			question.setCorrectOption(correctOption);

			MockTestQuestionDAO questionDAO = new MockTestQuestionDAO();
			MockTestQuestion existing = questionDAO.findById(id);
			if (existing == null) {
				req.setAttribute("error", "Question not found");
				req.getRequestDispatcher("/WEB-INF/views/edit-mock-test-question.jsp").forward(req, resp);
				return;
			}

			boolean updated = questionDAO.update(question);
			if (updated) {
				resp.sendRedirect("/exam-portal/mock-test-questions?mockTestId=" + existing.getMockTestId() + "&updated=1");
			} else {
				req.setAttribute("error", "Failed to update question");
				req.getRequestDispatcher("/WEB-INF/views/edit-mock-test-question.jsp").forward(req, resp);
			}
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}

	private void deleteQuestion(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String idStr = req.getParameter("id");
		if (idStr == null || idStr.isEmpty()) {
			resp.sendRedirect("/exam-portal/admin/dashboard");
			return;
		}

		try {
			int id = Integer.parseInt(idStr);
			MockTestQuestionDAO questionDAO = new MockTestQuestionDAO();
			MockTestQuestion question = questionDAO.findById(id);
			if (question != null) {
				questionDAO.delete(id);
				resp.sendRedirect("/exam-portal/mock-test-questions?mockTestId=" + question.getMockTestId() + "&deleted=1");
			} else {
				resp.sendRedirect("/exam-portal/admin/dashboard");
			}
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}
}

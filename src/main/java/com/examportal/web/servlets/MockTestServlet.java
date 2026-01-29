package com.examportal.web.servlets;

import com.examportal.dao.MockTestDAO;
import com.examportal.dao.ExamDAO;
import com.examportal.model.MockTest;
import com.examportal.model.Exam;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "MockTestServlet", urlPatterns = "/mock-tests")
public class MockTestServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userRole") == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
			resp.sendRedirect("/exam-portal/login.jsp");
			return;
		}

		String examIdStr = req.getParameter("examId");
		if (examIdStr == null || examIdStr.isEmpty()) {
			resp.sendRedirect("/exam-portal/admin/dashboard");
			return;
		}

		try {
			int examId = Integer.parseInt(examIdStr);
			MockTestDAO mockTestDAO = new MockTestDAO();
			ExamDAO examDAO = new ExamDAO();
			
			Exam exam = examDAO.findById(examId);
			if (exam == null) {
				resp.sendRedirect("/exam-portal/admin/dashboard");
				return;
			}
			
			List<MockTest> mockTests = mockTestDAO.findByExamId(examId);
			
			req.setAttribute("exam", exam);
			req.setAttribute("mockTests", mockTests);
			req.getRequestDispatcher("/WEB-INF/views/mock-test-list.jsp").forward(req, resp);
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
			createMockTest(req, resp);
		} else if ("update".equals(action)) {
			updateMockTest(req, resp);
		} else if ("delete".equals(action)) {
			deleteMockTest(req, resp);
		}
	}

	private void createMockTest(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String examIdStr = req.getParameter("examId");
		String title = req.getParameter("title");
		String description = req.getParameter("description");
		String durationStr = req.getParameter("durationMinutes");
		String totalMarksStr = req.getParameter("totalMarks");

		if (examIdStr == null || title == null || durationStr == null || totalMarksStr == null ||
			examIdStr.isEmpty() || title.isEmpty() || durationStr.isEmpty() || totalMarksStr.isEmpty()) {
			req.setAttribute("error", "All fields are required");
			req.getRequestDispatcher("/WEB-INF/views/create-mock-test.jsp").forward(req, resp);
			return;
		}

		try {
			int examId = Integer.parseInt(examIdStr);
			int duration = Integer.parseInt(durationStr);
			int totalMarks = Integer.parseInt(totalMarksStr);
			int userId = (Integer) req.getSession().getAttribute("userId");

			MockTest mockTest = new MockTest();
			mockTest.setExamId(examId);
			mockTest.setTitle(title);
			mockTest.setDescription(description);
			mockTest.setDurationMinutes(duration);
			mockTest.setTotalMarks(totalMarks);
			mockTest.setCreatedByUserId(userId);

			MockTestDAO mockTestDAO = new MockTestDAO();
			int id = mockTestDAO.create(mockTest);
			if (id > 0) {
				resp.sendRedirect("/exam-portal/mock-tests?examId=" + examId + "&created=1");
			} else {
				req.setAttribute("error", "Failed to create mock test");
				req.getRequestDispatcher("/WEB-INF/views/create-mock-test.jsp").forward(req, resp);
			}
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}

	private void updateMockTest(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String idStr = req.getParameter("id");
		String title = req.getParameter("title");
		String description = req.getParameter("description");
		String durationStr = req.getParameter("durationMinutes");
		String totalMarksStr = req.getParameter("totalMarks");

		if (idStr == null || title == null || durationStr == null || totalMarksStr == null ||
			idStr.isEmpty() || title.isEmpty() || durationStr.isEmpty() || totalMarksStr.isEmpty()) {
			req.setAttribute("error", "All fields are required");
			req.getRequestDispatcher("/WEB-INF/views/edit-mock-test.jsp").forward(req, resp);
			return;
		}

		try {
			int id = Integer.parseInt(idStr);
			int duration = Integer.parseInt(durationStr);
			int totalMarks = Integer.parseInt(totalMarksStr);

			MockTest mockTest = new MockTest();
			mockTest.setId(id);
			mockTest.setTitle(title);
			mockTest.setDescription(description);
			mockTest.setDurationMinutes(duration);
			mockTest.setTotalMarks(totalMarks);

			MockTestDAO mockTestDAO = new MockTestDAO();
			MockTest existing = mockTestDAO.findById(id);
			if (existing == null) {
				req.setAttribute("error", "Mock test not found");
				req.getRequestDispatcher("/WEB-INF/views/edit-mock-test.jsp").forward(req, resp);
				return;
			}

			boolean updated = mockTestDAO.update(mockTest);
			if (updated) {
				resp.sendRedirect("/exam-portal/mock-tests?examId=" + existing.getExamId() + "&updated=1");
			} else {
				req.setAttribute("error", "Failed to update mock test");
				req.getRequestDispatcher("/WEB-INF/views/edit-mock-test.jsp").forward(req, resp);
			}
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}

	private void deleteMockTest(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String idStr = req.getParameter("id");
		if (idStr == null || idStr.isEmpty()) {
			resp.sendRedirect("/exam-portal/admin/dashboard");
			return;
		}

		try {
			int id = Integer.parseInt(idStr);
			MockTestDAO mockTestDAO = new MockTestDAO();
			MockTest mockTest = mockTestDAO.findById(id);
			if (mockTest != null) {
				mockTestDAO.delete(id);
				resp.sendRedirect("/exam-portal/mock-tests?examId=" + mockTest.getExamId() + "&deleted=1");
			} else {
				resp.sendRedirect("/exam-portal/admin/dashboard");
			}
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}
}

package com.examportal.web.servlets;

import com.examportal.dao.MockTestDAO;
import com.examportal.model.MockTest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "StudentMockTestServlet", urlPatterns = "/student-mock-tests")
public class StudentMockTestServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null) {
			resp.sendRedirect(req.getContextPath() + "/login.jsp");
			return;
		}

		String examIdStr = req.getParameter("examId");
		if (examIdStr == null || examIdStr.isEmpty()) {
			resp.sendRedirect(req.getContextPath() + "/user/dashboard");
			return;
		}

		try {
			int examId = Integer.parseInt(examIdStr);
			MockTestDAO mockTestDAO = new MockTestDAO();
			List<MockTest> mockTests = mockTestDAO.findByExamId(examId);
			
			req.setAttribute("examId", examId);
			req.setAttribute("mockTests", mockTests);
			req.getRequestDispatcher("/WEB-INF/views/student-mock-test-list.jsp").forward(req, resp);
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}
}

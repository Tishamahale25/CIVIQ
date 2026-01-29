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

@WebServlet(name = "CreateMockTestQuestionServlet", urlPatterns = "/create-mock-test-question")
public class CreateMockTestQuestionServlet extends HttpServlet {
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
			MockTest mockTest = mockTestDAO.findById(mockTestId);
			if (mockTest == null) {
				resp.sendRedirect("/exam-portal/admin/dashboard");
				return;
			}
			req.setAttribute("mockTest", mockTest);
			req.getRequestDispatcher("/WEB-INF/views/create-mock-test-question.jsp").forward(req, resp);
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}
}

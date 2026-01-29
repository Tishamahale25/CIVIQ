package com.examportal.web.servlets;

import com.examportal.dao.ExamDAO;
import com.examportal.model.Exam;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "CreateMockTestServlet", urlPatterns = "/create-mock-test")
public class CreateMockTestServlet extends HttpServlet {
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
			ExamDAO examDAO = new ExamDAO();
			Exam exam = examDAO.findById(examId);
			if (exam == null) {
				resp.sendRedirect("/exam-portal/admin/dashboard");
				return;
			}
			req.getRequestDispatcher("/WEB-INF/views/create-mock-test.jsp").forward(req, resp);
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}
}

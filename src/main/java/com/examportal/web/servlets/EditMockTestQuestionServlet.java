package com.examportal.web.servlets;

import com.examportal.dao.MockTestQuestionDAO;
import com.examportal.model.MockTestQuestion;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "EditMockTestQuestionServlet", urlPatterns = "/edit-mock-test-question")
public class EditMockTestQuestionServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userRole") == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
			resp.sendRedirect("/exam-portal/login.jsp");
			return;
		}

		String idStr = req.getParameter("id");
		if (idStr == null || idStr.isEmpty()) {
			resp.sendRedirect("/exam-portal/admin/dashboard");
			return;
		}

		try {
			int id = Integer.parseInt(idStr);
			MockTestQuestionDAO questionDAO = new MockTestQuestionDAO();
			MockTestQuestion question = questionDAO.findById(id);
			if (question == null) {
				resp.sendRedirect("/exam-portal/admin/dashboard");
				return;
			}
			req.setAttribute("question", question);
			req.getRequestDispatcher("/WEB-INF/views/edit-mock-test-question.jsp").forward(req, resp);
		} catch (NumberFormatException | SQLException e) {
			throw new ServletException(e);
		}
	}
}

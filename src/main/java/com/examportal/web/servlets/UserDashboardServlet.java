package com.examportal.web.servlets;

import com.examportal.dao.ExamDAO;
import com.examportal.dao.ResultDAO;
import com.examportal.model.Exam;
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

@WebServlet(name = "UserDashboardServlet", urlPatterns = "/user/dashboard")
public class UserDashboardServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null) {
			resp.sendRedirect(req.getContextPath() + "/login.jsp");
			return;
		}
		int userId = (int) session.getAttribute("userId");
		ExamDAO examDAO = new ExamDAO();
		ResultDAO resultDAO = new ResultDAO();
		try {
			List<Exam> exams = examDAO.findAll();
			List<Result> results = resultDAO.findByUserId(userId);
			req.setAttribute("exams", exams);
			req.setAttribute("results", results);
			req.getRequestDispatcher("/WEB-INF/views/user-dashboard.jsp").forward(req, resp);
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}
} 
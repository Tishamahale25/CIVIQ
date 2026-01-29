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
import java.util.List;

@WebServlet(name = "AdminDashboardServlet", urlPatterns = {"/admin/dashboard", "/admin/exam/*"})
public class AdminDashboardServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session == null || session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("userRole"))) {
			resp.sendRedirect(req.getContextPath() + "/login.jsp");
			return;
		}

		String pathInfo = req.getPathInfo();
		ExamDAO examDAO = new ExamDAO();

		try {
			if (pathInfo == null || pathInfo.equals("/")) {
				// Show all exams
				List<Exam> exams = examDAO.findAll();
				req.setAttribute("exams", exams);
				req.getRequestDispatcher("/WEB-INF/views/admin-dashboard.jsp").forward(req, resp);
			} else if (pathInfo.equals("/create")) {
				// Show create form
				req.getRequestDispatcher("/WEB-INF/views/create-exam.jsp").forward(req, resp);
			} else if (pathInfo.startsWith("/edit/")) {
				// Show edit form
				int examId = Integer.parseInt(pathInfo.substring(6));
				Exam exam = examDAO.findById(examId);
				if (exam != null) {
					req.setAttribute("exam", exam);
					req.getRequestDispatcher("/WEB-INF/views/edit-exam.jsp").forward(req, resp);
				} else {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Exam not found");
				}
			} else if (pathInfo.startsWith("/delete/")) {
				// Delete exam
				int examId = Integer.parseInt(pathInfo.substring(8));
				boolean deleted = examDAO.delete(examId);
				if (deleted) {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?success=Exam deleted successfully");
				} else {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Failed to delete exam");
				}
			}
		} catch (SQLException e) {
			throw new ServletException(e);
		} catch (NumberFormatException e) {
			resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Invalid exam ID");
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
		ExamDAO examDAO = new ExamDAO();
		int adminUserId = (Integer) session.getAttribute("userId");

		try {
			if (pathInfo == null || pathInfo.equals("/")) {
				// Create new exam
				Exam exam = new Exam();
				exam.setTitle(req.getParameter("title"));
				exam.setDescription(req.getParameter("description"));
				exam.setDurationMinutes(Integer.parseInt(req.getParameter("durationMinutes")));
				exam.setTotalMarks(Integer.parseInt(req.getParameter("totalMarks")));
				exam.setCreatedByUserId(adminUserId);

				boolean created = examDAO.create(exam);
				if (created) {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?success=Exam created successfully");
				} else {
					resp.sendRedirect(req.getContextPath() + "/admin/exam/create?error=Failed to create exam");
				}
			} else if (pathInfo.startsWith("/edit/")) {
				// Update exam
				int examId = Integer.parseInt(pathInfo.substring(6));
				Exam exam = new Exam();
				exam.setId(examId);
				exam.setTitle(req.getParameter("title"));
				exam.setDescription(req.getParameter("description"));
				exam.setDurationMinutes(Integer.parseInt(req.getParameter("durationMinutes")));
				exam.setTotalMarks(Integer.parseInt(req.getParameter("totalMarks")));
				exam.setCreatedByUserId(adminUserId);

				boolean updated = examDAO.update(exam);
				if (updated) {
					resp.sendRedirect(req.getContextPath() + "/admin/dashboard?success=Exam updated successfully");
				} else {
					resp.sendRedirect(req.getContextPath() + "/admin/exam/edit/" + examId + "?error=Failed to update exam");
				}
			}
		} catch (SQLException e) {
			throw new ServletException(e);
		} catch (NumberFormatException e) {
			resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=Invalid input data");
		}
	}
} 
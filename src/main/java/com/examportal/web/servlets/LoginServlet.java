package com.examportal.web.servlets;

import com.examportal.dao.UserDAO;
import com.examportal.model.User;
import com.examportal.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "LoginServlet", urlPatterns = "/login")
public class LoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		String password = req.getParameter("password");

		if (email == null || password == null || email.isEmpty() || password.isEmpty()) {
			req.setAttribute("error", "Email and password are required");
			req.getRequestDispatcher("login.jsp").forward(req, resp);
			return;
		}

		UserDAO userDAO = new UserDAO();
		try {
			User user = userDAO.findByEmail(email);
			if (user != null && user.getPasswordHash().equals(PasswordUtil.sha256(password))) {
				// Check if email is verified
				if (!user.isEmailVerified()) {
					req.setAttribute("error", "Please verify your email before logging in. Check your email for the verification code.");
					req.setAttribute("email", email);
					req.getRequestDispatcher("verify-email.jsp").forward(req, resp);
					return;
				}
				
				HttpSession session = req.getSession(true);
				session.setAttribute("userId", user.getId());
				session.setAttribute("userRole", user.getRole());
				if ("ADMIN".equals(user.getRole())) {
					resp.sendRedirect("/exam-portal/admin/dashboard");
				} else {
					resp.sendRedirect("/exam-portal/user/dashboard");
				}
				return;
			}
			req.setAttribute("error", "Invalid credentials");
			req.getRequestDispatcher("login.jsp").forward(req, resp);
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}
} 
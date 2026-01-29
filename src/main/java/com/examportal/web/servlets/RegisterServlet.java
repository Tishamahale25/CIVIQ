package com.examportal.web.servlets;

import com.examportal.dao.UserDAO;
import com.examportal.model.User;
import com.examportal.util.PasswordUtil;
import com.examportal.util.EmailService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;

@WebServlet(name = "RegisterServlet", urlPatterns = "/register")
public class RegisterServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password = req.getParameter("password");

		if (name == null || email == null || password == null || name.isEmpty() || email.isEmpty() || password.isEmpty()) {
			req.setAttribute("error", "All fields are required");
			req.getRequestDispatcher("register.jsp").forward(req, resp);
			return;
		}

		UserDAO userDAO = new UserDAO();
		try {
			User existing = userDAO.findByEmail(email);
			if (existing != null) {
				req.setAttribute("error", "Email already registered");
				req.getRequestDispatcher("register.jsp").forward(req, resp);
				return;
			}
			
			// Generate OTP and set expiration time (10 minutes from now)
			String otp = EmailService.generateOTP();
			LocalDateTime otpExpiresAt = LocalDateTime.now().plusMinutes(10);
			
			User user = new User();
			user.setName(name);
			user.setEmail(email);
			user.setPasswordHash(PasswordUtil.sha256(password));
			user.setRole("USER");
			user.setEmailVerified(false);
			user.setOtp(otp);
			user.setOtpExpiresAt(otpExpiresAt);
			
			int id = userDAO.create(user);
			if (id > 0) {
				// Send OTP email
				boolean emailSent = EmailService.sendOTP(email, otp);
				if (emailSent) {
					req.setAttribute("success", "Registration successful! Please check your email for OTP verification.");
					req.setAttribute("email", email);
					req.getRequestDispatcher("verify-email.jsp").forward(req, resp);
				} else {
					req.setAttribute("error", "Registration successful but failed to send verification email. Please contact support.");
					req.getRequestDispatcher("register.jsp").forward(req, resp);
				}
				return;
			}
			req.setAttribute("error", "Failed to register");
			req.getRequestDispatcher("register.jsp").forward(req, resp);
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}
} 
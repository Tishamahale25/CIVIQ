package com.examportal.web.servlets;

import com.examportal.dao.UserDAO;
import com.examportal.model.User;
import com.examportal.util.EmailService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;

@WebServlet(name = "ResendOTPServlet", urlPatterns = "/resend-otp")
public class ResendOTPServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");

		if (email == null || email.isEmpty()) {
			resp.getWriter().write("error");
			return;
		}

		UserDAO userDAO = new UserDAO();
		try {
			User user = userDAO.findByEmail(email);
			if (user == null) {
				resp.getWriter().write("error");
				return;
			}

			// Generate new OTP and set expiration time (10 minutes from now)
			String newOTP = EmailService.generateOTP();
			LocalDateTime otpExpiresAt = LocalDateTime.now().plusMinutes(10);

			// Update OTP in database
			boolean updated = userDAO.updateOTP(email, newOTP, otpExpiresAt);
			if (updated) {
				// Send new OTP email
				boolean emailSent = EmailService.sendOTP(email, newOTP);
				if (emailSent) {
					resp.getWriter().write("success");
				} else {
					resp.getWriter().write("error");
				}
			} else {
				resp.getWriter().write("error");
			}
		} catch (SQLException e) {
			resp.getWriter().write("error");
		}
	}
}

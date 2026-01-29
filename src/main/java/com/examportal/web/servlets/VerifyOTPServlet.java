package com.examportal.web.servlets;

import com.examportal.dao.UserDAO;
import com.examportal.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;

@WebServlet(name = "VerifyOTPServlet", urlPatterns = "/verify-otp")
public class VerifyOTPServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		String otp1 = req.getParameter("otp1");
		String otp2 = req.getParameter("otp2");
		String otp3 = req.getParameter("otp3");
		String otp4 = req.getParameter("otp4");
		String otp5 = req.getParameter("otp5");
		String otp6 = req.getParameter("otp6");

		if (email == null || otp1 == null || otp2 == null || otp3 == null || otp4 == null || otp5 == null || otp6 == null) {
			req.setAttribute("error", "Please enter the complete OTP");
			req.setAttribute("email", email);
			req.getRequestDispatcher("verify-email.jsp").forward(req, resp);
			return;
		}

		String enteredOTP = otp1 + otp2 + otp3 + otp4 + otp5 + otp6;

		UserDAO userDAO = new UserDAO();
		try {
			User user = userDAO.findByEmail(email);
			if (user == null) {
				req.setAttribute("error", "User not found");
				req.setAttribute("email", email);
				req.getRequestDispatcher("verify-email.jsp").forward(req, resp);
				return;
			}

			// Check if OTP is expired
			if (user.getOtpExpiresAt() != null && LocalDateTime.now().isAfter(user.getOtpExpiresAt())) {
				req.setAttribute("error", "OTP has expired. Please request a new one.");
				req.setAttribute("email", email);
				req.getRequestDispatcher("verify-email.jsp").forward(req, resp);
				return;
			}

			// Verify OTP
			if (enteredOTP.equals(user.getOtp())) {
				// Mark email as verified
				boolean verified = userDAO.verifyEmail(email);
				if (verified) {
					req.setAttribute("success", "Email verified successfully! You can now login.");
					req.getRequestDispatcher("login.jsp").forward(req, resp);
				} else {
					req.setAttribute("error", "Failed to verify email. Please try again.");
					req.setAttribute("email", email);
					req.getRequestDispatcher("verify-email.jsp").forward(req, resp);
				}
			} else {
				req.setAttribute("error", "Invalid OTP. Please check and try again.");
				req.setAttribute("email", email);
				req.getRequestDispatcher("verify-email.jsp").forward(req, resp);
			}
		} catch (SQLException e) {
			throw new ServletException(e);
		}
	}
}

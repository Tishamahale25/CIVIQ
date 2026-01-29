package com.examportal.util;

import javax.mail.*;
import javax.mail.internet.*;
import java.util.Properties;
import java.util.Random;

public class EmailService {
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    private static final String USERNAME = "civiqportal@gmail.com";
    private static final String PASSWORD = "yfcf ixsm gbxn gehm";
    
    public static String generateOTP() {
        Random random = new Random();
        int otp = 100000 + random.nextInt(900000);
        return String.valueOf(otp);
    }
    
    public static boolean sendOTP(String toEmail, String otp) {
        try {
            Properties props = new Properties();
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", SMTP_HOST);
            props.put("mail.smtp.port", SMTP_PORT);
            props.put("mail.smtp.ssl.trust", SMTP_HOST);
            
            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(USERNAME, PASSWORD);
                }
            });
            
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(USERNAME));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("Exam Portal - Email Verification OTP");
            
            String emailBody = "<html><body style='font-family: Arial, sans-serif;'>" +
                "<div style='max-width: 600px; margin: 0 auto; padding: 20px;'>" +
                "<h2 style='color: #333; text-align: center;'>Exam Portal Email Verification</h2>" +
                "<p style='font-size: 16px; color: #666;'>Hello,</p>" +
                "<p style='font-size: 16px; color: #666;'>Thank you for registering with Exam Portal. Please use the following OTP to verify your email address:</p>" +
                "<div style='background: #f8f9fa; border: 2px solid #667eea; border-radius: 10px; padding: 20px; text-align: center; margin: 20px 0;'>" +
                "<h1 style='color: #667eea; font-size: 32px; margin: 0; letter-spacing: 5px;'>" + otp + "</h1>" +
                "</div>" +
                "<p style='font-size: 14px; color: #999;'>This OTP is valid for 10 minutes. If you didn't request this verification, please ignore this email.</p>" +
                "<hr style='border: none; border-top: 1px solid #eee; margin: 20px 0;'>" +
                "<p style='font-size: 12px; color: #999; text-align: center;'>© 2025 Exam Portal. All rights reserved.</p>" +
                "</div></body></html>";
            
            message.setContent(emailBody, "text/html");
            
            Transport.send(message);
            return true;
        } catch (MessagingException e) {
            e.printStackTrace();
            return false;
        }
    }
}

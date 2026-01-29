package com.examportal.util;

import jakarta.servlet.*;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConnectionManager {
	private static String jdbcUrl;
	private static String jdbcUsername;
	private static String jdbcPassword;
	private static boolean initialized = false;

	public static synchronized void initialize(ServletContext context) {
		if (initialized) {
			return;
		}
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new RuntimeException("MySQL JDBC Driver not found", e);
		}

		String urlFromContext = context.getInitParameter("jdbc.url");
		String userFromContext = context.getInitParameter("jdbc.username");
		String passFromContext = context.getInitParameter("jdbc.password");

		if (urlFromContext != null && userFromContext != null && passFromContext != null) {
			jdbcUrl = urlFromContext;
			jdbcUsername = userFromContext;
			jdbcPassword = passFromContext;
			initialized = true;
			return;
		}

		try (InputStream inputStream = DBConnectionManager.class.getClassLoader().getResourceAsStream("db.properties")) {
			if (inputStream == null) {
				throw new RuntimeException("db.properties not found in classpath and context params not set");
			}
			Properties properties = new Properties();
			properties.load(inputStream);
			jdbcUrl = properties.getProperty("jdbc.url");
			jdbcUsername = properties.getProperty("jdbc.username");
			jdbcPassword = properties.getProperty("jdbc.password");
			initialized = true;
		} catch (IOException e) {
			throw new RuntimeException("Failed to load database properties", e);
		}
	}

	public static Connection getConnection() throws SQLException {
		if (!initialized) {
			throw new IllegalStateException("DBConnectionManager not initialized. Call initialize() during app startup.");
		}
		return DriverManager.getConnection(jdbcUrl, jdbcUsername, jdbcPassword);
	}
} 
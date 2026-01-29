package com.examportal.dao;

import com.examportal.util.DBConnectionManager;

import java.sql.Connection;
import java.sql.SQLException;

public abstract class BaseDAO {
	protected Connection getConnection() throws SQLException {
		return DBConnectionManager.getConnection();
	}
} 
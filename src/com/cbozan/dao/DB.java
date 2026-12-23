package com.cbozan.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/** PostgreSQL connection configured only through environment variables. */
public class DB {
    public static String ERROR_MESSAGE = "";
    private static Connection connection;

    private DB() {}

    public static synchronized Connection getConnection() {
        try {
            if (connection == null || connection.isClosed()) {
                String url = System.getenv().getOrDefault(
                    "DB_URL", "jdbc:postgresql://localhost:5432/employer_worker_db");
                String username = System.getenv().getOrDefault("DB_USERNAME", "postgres");
                String password = System.getenv("DB_PASSWORD");
                if (password == null || password.isBlank()) {
                    ERROR_MESSAGE = "Set DB_PASSWORD before starting the application.";
                    return null;
                }
                connection = DriverManager.getConnection(url, username, password);
                ERROR_MESSAGE = "";
            }
            return connection;
        } catch (SQLException e) {
            ERROR_MESSAGE = e.getMessage();
            System.err.println("Database connection failed: " + e.getMessage());
            return null;
        }
    }

    public static synchronized void destroyConnection() {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException e) {
                System.err.println("Database close failed: " + e.getMessage());
            } finally {
                connection = null;
            }
        }
    }
}

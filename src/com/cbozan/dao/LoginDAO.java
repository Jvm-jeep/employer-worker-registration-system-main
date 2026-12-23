package com.cbozan.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/** Authentication query using parameters rather than SQL string concatenation. */
public class LoginDAO {
    public boolean verifyLogin(String username, String pass) {
        String query = "SELECT id FROM auth WHERE username = ? AND pass = ?";
        Connection conn = DB.getConnection();
        if (conn == null) {
            return false;
        }
        try (PreparedStatement statement = conn.prepareStatement(query)) {
            statement.setString(1, username);
            statement.setString(2, pass);
            try (ResultSet results = statement.executeQuery()) {
                return results.next();
            }
        } catch (SQLException e) {
            DB.ERROR_MESSAGE = e.getMessage();
            System.err.println("Login verification failed: " + e.getMessage());
            return false;
        }
    }
}

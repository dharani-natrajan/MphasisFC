package com.cafeteria.dao;

import java.sql.*;
import com.cafeteria.config.DBConnection;
import com.cafeteria.model.User;

public class UserDAO {

    public User checkLogin(String empId, String password) {
        User user = null;
        try (Connection conn = DBConnection.getConnection()) {
            // Check matching ID and Password
            String sql = "SELECT * FROM users WHERE employee_id = ? AND password = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, empId);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setEmployeeId(rs.getString("employee_id"));
                user.setFullName(rs.getString("full_name"));
                user.setRole(rs.getString("role"));
                user.setFirstLogin(rs.getBoolean("is_first_login"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
}
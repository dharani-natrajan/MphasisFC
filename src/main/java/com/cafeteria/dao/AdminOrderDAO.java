package com.cafeteria.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.cafeteria.model.Order;
import com.cafeteria.config.DBConnection;

public class AdminOrderDAO {

    // 1. Get all orders (Latest first)
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            // Join to get the person's name
            String sql = "SELECT o.id, u.full_name, u.employee_id, o.order_date, o.session_type, o.total_amount, o.status " +
                         "FROM orders o " +
                         "JOIN users u ON o.user_id = u.id " +
                         "ORDER BY o.order_date DESC";
            
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setEmployeeName(rs.getString("full_name"));
                order.setEmployeeId(rs.getString("employee_id"));
                order.setOrderDate(rs.getString("order_date"));
                order.setSessionType(rs.getString("session_type"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setStatus(rs.getString("status"));
                list.add(order);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 2. Update Order Status (e.g., PLACED -> PREPARING -> READY)
    public boolean updateStatus(int orderId, String newStatus) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE orders SET status = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, newStatus);
            ps.setInt(2, orderId);
            if (ps.executeUpdate() == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }
}
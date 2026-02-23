package com.cafeteria.dao;

import java.sql.*;
import com.cafeteria.config.DBConnection;
import com.cafeteria.model.DashboardStats;

public class OrderDAO {

    public DashboardStats getTodayStats() {
        DashboardStats stats = new DashboardStats();
        
        try (Connection conn = DBConnection.getConnection()) {
            // 1. Get Total Orders & Revenue for TODAY
            String sql1 = "SELECT COUNT(*) as count, SUM(total_amount) as revenue FROM orders WHERE DATE(order_date) = CURDATE()";
            PreparedStatement ps1 = conn.prepareStatement(sql1);
            ResultSet rs1 = ps1.executeQuery();
            
            if (rs1.next()) {
                stats.setTotalOrders(rs1.getInt("count"));
                stats.setTotalRevenue(rs1.getDouble("revenue")); // Might be null if 0 orders
            }

            // 2. Get Pending Orders (Status = PLACED or ACCEPTED or PREPARING)
            String sql2 = "SELECT COUNT(*) as pending FROM orders WHERE status IN ('PLACED', 'ACCEPTED', 'PREPARING') AND DATE(order_date) = CURDATE()";
            PreparedStatement ps2 = conn.prepareStatement(sql2);
            ResultSet rs2 = ps2.executeQuery();
            
            if (rs2.next()) {
                stats.setPendingOrders(rs2.getInt("pending"));
            }
            
        } catch (Exception e) { e.printStackTrace(); }
        
        return stats;
    }
}
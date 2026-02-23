package com.cafeteria.dao;

import java.sql.*;
import java.util.*;
import com.cafeteria.model.DailySchedule;
import com.cafeteria.config.DBConnection;

public class ScheduleDAO {

    // 1. GET TODAY'S SCHEDULE (Using a JOIN to get the food name)
    public List<DailySchedule> getTodaysSchedule() {
        List<DailySchedule> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            // Join daily_schedule with menu_items to get the actual name of the food
            String sql = "SELECT ds.*, m.name as menu_name " +
                         "FROM daily_schedule ds " +
                         "JOIN menu_items m ON ds.menu_item_id = m.id " +
                         "WHERE ds.available_date = CURDATE() " +
                         "ORDER BY ds.session_type, m.name";
            
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                DailySchedule ds = new DailySchedule();
                ds.setId(rs.getInt("id"));
                ds.setMenuItemId(rs.getInt("menu_item_id"));
                ds.setMenuItemName(rs.getString("menu_name")); // From the JOIN
                ds.setAvailableDate(rs.getDate("available_date"));
                ds.setSessionType(rs.getString("session_type"));
                
                // Handle null stock correctly
                int stock = rs.getInt("stock_qty");
                if (rs.wasNull()) {
                    ds.setStockQty(null);
                } else {
                    ds.setStockQty(stock);
                }
                
                list.add(ds);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 2. ADD ITEM TO SCHEDULE
    public boolean addToSchedule(DailySchedule ds) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            // IF NULL stock is provided, handle it
            String sql = "INSERT INTO daily_schedule (menu_item_id, available_date, session_type, stock_qty) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, ds.getMenuItemId());
            ps.setDate(2, ds.getAvailableDate());
            ps.setString(3, ds.getSessionType());
            
            if (ds.getStockQty() == null) {
                ps.setNull(4, java.sql.Types.INTEGER);
            } else {
                ps.setInt(4, ds.getStockQty());
            }

            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }

    // 3. REMOVE FROM SCHEDULE
    public boolean removeFromSchedule(int scheduleId) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM daily_schedule WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, scheduleId);
            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }
}
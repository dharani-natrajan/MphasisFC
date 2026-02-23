package com.cafeteria.dao;

import java.sql.*;
import java.util.*;
import com.cafeteria.model.MenuItem;
import com.cafeteria.config.DBConnection; 

public class MenuDAO {

    // 1. GET ALL ITEMS
    public List<MenuItem> getAllMenuItems() {
        List<MenuItem> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            // We only show 'active' items (Soft Delete logic)
            String sql = "SELECT * FROM menu_items WHERE is_active = TRUE";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                MenuItem item = new MenuItem();
                item.setId(rs.getInt("id"));
                item.setName(rs.getString("name"));
                item.setDescription(rs.getString("description"));
                item.setPrice(rs.getDouble("base_price"));
                item.setType(rs.getString("type"));
                item.setImageUrl(rs.getString("image_url"));
                list.add(item);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
 // 2. ADD NEW ITEM
    public boolean addMenuItem(MenuItem item) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO menu_items (name, description, base_price, type, image_url) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, item.getName());
            ps.setString(2, item.getDescription());
            ps.setDouble(3, item.getPrice());
            ps.setString(4, item.getType());
            ps.setString(5, item.getImageUrl());

            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }

    // 3. GET SINGLE ITEM (For Edit Form)
    public MenuItem getMenuItemById(int id) {
        MenuItem item = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM menu_items WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                item = new MenuItem();
                item.setId(rs.getInt("id"));
                item.setName(rs.getString("name"));
                item.setDescription(rs.getString("description"));
                item.setPrice(rs.getDouble("base_price"));
                item.setType(rs.getString("type"));
                item.setImageUrl(rs.getString("image_url"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return item;
    }

    // 4. UPDATE ITEM
    public boolean updateMenuItem(MenuItem item) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE menu_items SET name=?, description=?, base_price=?, type=?, image_url=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, item.getName());
            ps.setString(2, item.getDescription());
            ps.setDouble(3, item.getPrice());
            ps.setString(4, item.getType());
            ps.setString(5, item.getImageUrl());
            ps.setInt(6, item.getId());

            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }

    // 5. DELETE ITEM (Soft Delete - recommended so old orders don't break)
    public boolean deleteMenuItem(int id) {
        boolean f = false;
        try (Connection conn = DBConnection.getConnection()) {
            // We set is_active to FALSE instead of DELETING to preserve order history!
            String sql = "UPDATE menu_items SET is_active = FALSE WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            int i = ps.executeUpdate();
            if (i == 1) f = true;
        } catch (Exception e) { e.printStackTrace(); }
        return f;
    }
    
    // We will add addMenuItem() and deleteMenuItem() later!
}
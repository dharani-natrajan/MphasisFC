package com.cafeteria.admin.menu;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cafeteria.dao.MenuDAO;
import com.cafeteria.model.MenuItem;

@WebServlet("/admin/saveMenu")
public class MenuSaveServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // 1. Get data from the form
        String idStr = request.getParameter("id"); // Hidden field in form
        String name = request.getParameter("name");
        String desc = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String type = request.getParameter("type");
        String image = "default.jpg"; // Placeholder for now

        // 2. Package it into our Object
        MenuItem item = new MenuItem();
        item.setName(name);
        item.setDescription(desc);
        item.setPrice(price);
        item.setType(type);
        item.setImageUrl(image);

        MenuDAO dao = new MenuDAO();
        
        // 3. Logic: If ID exists, UPDATE. If ID is empty, ADD NEW.
        if (idStr != null && !idStr.trim().isEmpty()) {
            item.setId(Integer.parseInt(idStr));
            dao.updateMenuItem(item);
        } else {
            dao.addMenuItem(item);
        }
        
        // 4. Send them back to the Menu List
        response.sendRedirect("menu");
    }
}
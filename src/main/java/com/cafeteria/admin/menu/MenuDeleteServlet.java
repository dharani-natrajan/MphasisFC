package com.cafeteria.admin.menu;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cafeteria.dao.MenuDAO;

@WebServlet("/admin/deleteMenu")
public class MenuDeleteServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            MenuDAO dao = new MenuDAO();
            dao.deleteMenuItem(id);
        }
        
        response.sendRedirect("menu");
    }
}
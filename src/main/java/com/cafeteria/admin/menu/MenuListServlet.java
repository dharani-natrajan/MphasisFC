package com.cafeteria.admin.menu;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cafeteria.dao.MenuDAO;
import com.cafeteria.model.MenuItem;

@WebServlet("/admin/menu")
public class MenuListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        MenuDAO dao = new MenuDAO();
        List<MenuItem> list = dao.getAllMenuItems();
        
        request.setAttribute("menuList", list);
        
        // Forward to the JSP
        request.getRequestDispatcher("/admin/menu-list.jsp").forward(request, response);
    }
}
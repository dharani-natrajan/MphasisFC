package com.cafeteria.admin;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cafeteria.dao.AdminOrderDAO;
import com.cafeteria.model.Order;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {
    
    // Displays the list of orders
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        AdminOrderDAO dao = new AdminOrderDAO();
        List<Order> orderList = dao.getAllOrders();
        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("/admin/orders-view.jsp").forward(request, response);
    }

    // Handles the "Update Status" button
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String newStatus = request.getParameter("status");
        
        AdminOrderDAO dao = new AdminOrderDAO();
        dao.updateStatus(orderId, newStatus);
        
        // Refresh the page
        response.sendRedirect(request.getContextPath() + "/admin/orders");
    }
}
package com.cafeteria.admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.cafeteria.dao.OrderDAO;
import com.cafeteria.model.DashboardStats;

// IMPORTANT: This URL matches where the LoginServlet sends the Admin!
@WebServlet("/admin/dashboard") 
public class DashboardServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Security Check: Is user logged in?
        HttpSession session = request.getSession(false); // Don't create new if null
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        // 1. Get Stats from DB
        OrderDAO dao = new OrderDAO();
        DashboardStats stats = dao.getTodayStats();
        
        // 2. Send to JSP
        request.setAttribute("stats", stats);
        
        // 3. Forward (Note: We forward to a VIEW file, not the URL itself to avoid loops)
        // Trick: We will name the actual JSP "dashboard-view.jsp" to avoid naming conflicts
        request.getRequestDispatcher("/admin/dashboard-view.jsp").forward(request, response);
    }
}
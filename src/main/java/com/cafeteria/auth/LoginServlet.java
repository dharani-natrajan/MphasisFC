package com.cafeteria.auth;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.cafeteria.dao.UserDAO;
import com.cafeteria.model.User;

@WebServlet("/auth/login")
public class LoginServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String empId = request.getParameter("empId");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.checkLogin(empId, password);

        if (user != null) {
            // 1. Login Success: Create Session
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            // 2. Check First Time Login
            if (user.isFirstLogin()) {
                response.sendRedirect("../change-password.jsp");
            } 
            // 3. Check Role for Routing
            else if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect("../admin/dashboard");
            } else {
                response.sendRedirect("../employee/menu.jsp");
            }
        } else {
            // 4. Login Failed
            request.setAttribute("errorMessage", "Invalid ID or Password");
            request.getRequestDispatcher("../login.jsp").forward(request, response);
        }
    }
}
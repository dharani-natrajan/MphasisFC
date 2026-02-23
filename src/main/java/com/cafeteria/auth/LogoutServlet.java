package com.cafeteria.auth;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/auth/logout")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // 1. Get the current session (if it exists)
        HttpSession session = request.getSession(false);
        
        // 2. Destroy it
        if (session != null) {
            session.invalidate();
        }
        
        // 3. Send them back to the login page
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}
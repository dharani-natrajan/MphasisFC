package com.mphasis.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.mphasis.dao.AdminDAO;
import com.mphasis.model.Admin;

@WebServlet("/AdminDashboard")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String adminId = req.getParameter("adminId");
        String password = req.getParameter("password");

        AdminDAO dao = new AdminDAO();
        Admin admin = dao.validateAdmin(adminId, password);

        if (admin != null) {
            HttpSession session = req.getSession();
            session.setAttribute("admin", admin);
            res.sendRedirect("login.jsp");
        } else {
            res.sendRedirect("adminLogin.jsp?error=invalid");
        }
    }
}

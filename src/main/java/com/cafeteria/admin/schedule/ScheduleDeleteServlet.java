package com.cafeteria.admin.schedule;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cafeteria.dao.ScheduleDAO;

@WebServlet("/admin/deleteSchedule")
public class ScheduleDeleteServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            ScheduleDAO dao = new ScheduleDAO();
            dao.removeFromSchedule(id);
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/schedule");
    }
}
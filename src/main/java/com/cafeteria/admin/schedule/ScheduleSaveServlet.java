package com.cafeteria.admin.schedule;

import java.io.IOException;
import java.sql.Date;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cafeteria.dao.ScheduleDAO;
import com.cafeteria.model.DailySchedule;

@WebServlet("/admin/saveSchedule")
public class ScheduleSaveServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        int menuItemId = Integer.parseInt(request.getParameter("menuItemId"));
        String sessionType = request.getParameter("sessionType");
        String stockStr = request.getParameter("stockQty");
        
        DailySchedule ds = new DailySchedule();
        ds.setMenuItemId(menuItemId);
        ds.setSessionType(sessionType);
        
        // Set date to TODAY
        ds.setAvailableDate(new Date(System.currentTimeMillis()));
        
        // Handle optional stock quantity
        if (stockStr != null && !stockStr.trim().isEmpty()) {
            ds.setStockQty(Integer.parseInt(stockStr));
        } else {
            ds.setStockQty(null); // Unlimited
        }
        
        ScheduleDAO dao = new ScheduleDAO();
        dao.addToSchedule(ds);
        
        response.sendRedirect(request.getContextPath() + "/admin/schedule");
    }
}
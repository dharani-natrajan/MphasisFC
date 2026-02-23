package com.cafeteria.admin.schedule;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.cafeteria.dao.MenuDAO;
import com.cafeteria.dao.ScheduleDAO;
import com.cafeteria.model.DailySchedule;
import com.cafeteria.model.MenuItem;

@WebServlet("/admin/schedule")
public class ScheduleServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // 1. Get all active menu items (for the "Add to Schedule" dropdown)
        MenuDAO menuDao = new MenuDAO();
        List<MenuItem> menuList = menuDao.getAllMenuItems();
        request.setAttribute("menuList", menuList);
        
        // 2. Get today's current schedule
        ScheduleDAO scheduleDao = new ScheduleDAO();
        List<DailySchedule> scheduleList = scheduleDao.getTodaysSchedule();
        request.setAttribute("scheduleList", scheduleList);
        
        // 3. Go to the JSP page
        request.getRequestDispatcher("/admin/schedule.jsp").forward(request, response);
    }
}
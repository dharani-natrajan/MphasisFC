

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mphasis.dao.AdminDAO;
import com.mphasis.model.Admin;
import com.mphasis.util.EmailUtil;

@WebServlet("/Ex")
public class Ex extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String adminId = req.getParameter("adminId");

        AdminDAO dao = new AdminDAO();
        Admin admin = dao.getAdminById(adminId);

        if (admin != null) {
            EmailUtil.sendPassword(admin.getEmail(), admin.getPassword());
            res.sendRedirect("forgotPassword.jsp?status=sent");
        } else {
            res.sendRedirect("forgotPassword.jsp?status=invalid");
        }
    }
}

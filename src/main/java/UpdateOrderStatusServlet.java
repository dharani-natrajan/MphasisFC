import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateOrderServlet")
public class UpdateOrderStatusServlet extends HttpServlet {
 protected void doGet(HttpServletRequest r, HttpServletResponse s)
 throws IOException {

 int id = Integer.parseInt(r.getParameter("id"));

 try{
  Class.forName("com.mysql.cj.jdbc.Driver");
  Connection c = DriverManager.getConnection(
   "jdbc:mysql://localhost:3306/cafeteria_db","root","root");

  PreparedStatement p = c.prepareStatement(
   "UPDATE ordersstatus SET status='CONFIRMED' WHERE id=?");

  p.setInt(1, id);
  p.executeUpdate();
  c.close();
 }catch(Exception e){}

 s.sendRedirect("adminorders.jsp");
 }
}

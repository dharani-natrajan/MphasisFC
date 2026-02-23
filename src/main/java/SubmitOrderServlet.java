import com.razorpay.*;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SubmitOrderServlet")
public class SubmitOrderServlet extends HttpServlet {
 protected void doPost(HttpServletRequest r, HttpServletResponse s)
 throws IOException {

 String emp = r.getParameter("emp");
 String ref = r.getParameter("ref");

 try{
   Class.forName("com.mysql.cj.jdbc.Driver");
   Connection c = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/cafeteria_db","root","root@39");

   PreparedStatement p = c.prepareStatement(
    "INSERT INTO ordersstatus(emp,upi_ref,status) VALUES(?,?,?)");

   p.setString(1, emp);
   p.setString(2, ref);
   p.setString(3, "PENDING");
   p.executeUpdate();
   c.close();
 }catch(Exception e){e.printStackTrace();}

 s.sendRedirect("OrderPlaced.jsp");
 }
}


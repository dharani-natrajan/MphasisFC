<%@ page import="java.sql.*" %>
<h2>Pending Orders</h2>

<table border="1">
<tr><th>ID</th><th>Employee</th><th>UPI Ref</th><th>Action</th></tr>

<%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection c = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/cafeteria_db","root","root@39");

Statement s = c.createStatement();
ResultSet rs = s.executeQuery(
"SELECT * FROM ordersstatus WHERE status='PENDING'");

while(rs.next()){
%>
<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("emp")%></td>
<td><%=rs.getString("upi_ref")%></td>
<td>
<a href="UpdateOrderStatusServlet?id=<%=rs.getInt("id")%>">
Confirm
</a>
</td>
</tr>
<% } c.close(); %>
</table>

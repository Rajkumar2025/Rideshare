<%-- 
    Document   : Ridesharer1
    Created on : 15 Mar, 2025, 11:53:27 AM
    Author     : DELL
--%>

<%@page import="java.sql.DriverManager"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>login</title>
    </head>
    <body>
        <%
          String un = request.getParameter("username");  
          String ps = request.getParameter("password");  

          Class.forName("com.mysql.jdbc.Driver");
          Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
          PreparedStatement pst = con.prepareStatement("SELECT ridesharer_id FROM ridesharers WHERE username=? AND password=? AND status='Approved'");
          pst.setString(1, un);
          pst.setString(2, ps);
          ResultSet rs = pst.executeQuery();

          if (rs.next()) {
              String ridesharerId = rs.getString("ridesharer_id");
              session.setAttribute("user", un);
              session.setAttribute("ridesharer_id", ridesharerId);  // ✅ Store ridesharer_id in session

              out.print("<script>"
                     + "alert('Logged in successfully...!');"
                     + "location.href='Ridesharer_dashboard.jsp';"
                     + "</script>");
          } else {
              out.print("<script>"
                     + "alert('Invalid Login or Not Approved!');"
                     + "location.href='Ridesharer.jsp';"
                     + "</script>");
          }

          rs.close();
          pst.close();
          con.close();
        %>
    </body>
</html>

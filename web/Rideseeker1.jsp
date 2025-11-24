<%-- 
    Document   : Rideseeker1
    Created on : 15 Mar, 2025, 11:23:46 AM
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
          String un= request.getParameter("username");  
          String ps= request.getParameter("password");  
           
         Class.forName("com.mysql.jdbc.Driver");
         Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars","root","");
         Statement st=con.createStatement();
       ResultSet rs=st.executeQuery("select* from rideseekers where custom_id='"+un+"' and password='"+ps+"'");
         if(rs.next()){
             session.setAttribute("user",un);
             out.print("<script>"
                     +"alert('Logged in successfully...!');"
                     +"location.href='Rideseeker_dashboard.jsp';"
                     +"</script>");
             
         }
         else{
             out.print("<script>"
                     +"alert('Invaild Login');"
                     +"location.href='Rideseeker.jsp';"
                     +"</script>");
         }
         
         %>
            
    </body>
</html>


<%-- 
    Document   : RideSharer_dashboard1
    Created on : 19 Mar, 2025, 11:44:30 AM
    Author     : DELL
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="java.sql.DriverManager"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>RideSharer</title>
    </head>
    <body>
           <%
               String nm=request.getParameter("name");
               String pl=request.getParameter("pickup_location");
               String dt=request.getParameter("destination");
               String pr=request.getParameter("price");
               String pt=request.getParameter("pickup_time");
               String rt=request.getParameter("reaching_time");
               String wt=request.getParameter("No_of_seat");
//               String Status = "New";
               Class.forName("com.mysql.jdbc.Driver");
               Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars","root","");
            Statement st=con.createStatement();
            String sql="insert into ridesharedb(name,pickup_location,destination,price,pickup_time,reaching_time,No_of_seat)values('"+nm+"','"+pl+"','"+dt+"','"+pr+"','"+pt+"','"+rt+"','"+wt+"');";
            int i=st.executeUpdate(sql);
            if(i!=0){
                out.print("<script>"
                        +"alert('Rideshare successfully..!');"
                        +"location.href='./Ridesharer_dashboard.jsp';"
                        +"</script>"
                );
            }
            %>          
    </body>
</html>

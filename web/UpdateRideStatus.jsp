<%@ page import="java.sql.*" %>
<%
    Connection con = null;
    PreparedStatement ps = null;

    try {
        int rideId = Integer.parseInt(request.getParameter("ride_id"));

        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

        String query = "UPDATE ridesharedb SET status = 'Complete' WHERE ride_id = ?";
        ps = con.prepareStatement(query);
        ps.setInt(1, rideId);

        int rowsAffected = ps.executeUpdate();
        if (rowsAffected > 0) {
            response.sendRedirect("completeride.jsp?success=Ride+marked+as+complete");
        } else {
            response.sendRedirect("completeride.jsp?error=Ride+not+found");
        }
    } catch (Exception e) {
        response.sendRedirect("completeride.jsp?error=" + e.getMessage());
    } finally {
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
%>

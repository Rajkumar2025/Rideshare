<%@ page import="java.sql.*" %>
<%
    String ride_id = request.getParameter("ride_id");

    Connection con = null;
    PreparedStatement pst = null;

    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

        String sql = "UPDATE ridesharedb SET status = 'Booked' WHERE ride_id = ?";
        pst = con.prepareStatement(sql);
        pst.setInt(1, Integer.parseInt(ride_id));

        int rowsUpdated = pst.executeUpdate();
        if (rowsUpdated > 0) {
            response.sendRedirect("Rideseekview.jsp?msg=Ride Booked Successfully");
        } else {
            response.sendRedirect("Rideseekview.jsp?msg=Booking Failed");
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("Rideseekview.jsp?msg=Error Occurred");
    } finally {
        if (pst != null) pst.close();
        if (con != null) con.close();
    }
%>

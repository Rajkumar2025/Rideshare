<%@ page import="java.sql.*" %>
<%
    String ride_id = request.getParameter("ride_id");
    String status = request.getParameter("status");

    Connection con = null;
    PreparedStatement pst = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");

        String sql = "UPDATE ridesharedb SET status=? WHERE ride_id=?";
        pst = con.prepareStatement(sql);
        pst.setString(1, status);
        pst.setInt(2, Integer.parseInt(ride_id));

        int rowsUpdated = pst.executeUpdate();
        response.sendRedirect("ride_req.jsp?msg=Booking Updated");
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (pst != null) pst.close();
        if (con != null) con.close();
    }
%>

<%-- 
    Document   : completeride
    Created on : 1 Apr, 2025, 11:46:44 AM
    Author     : DELL
--%>

<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Complete Rides</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }
        .container {
            margin-top: 30px;
        }
        .table th {
            background-color: #343a40;
            color: white;
        }
        .btn-complete {
            background-color: #007bff;
            color: white;
            border-radius: 5px;
            padding: 5px 12px;
            border: none;
        }
        .btn-complete:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 class="text-center mb-4">Ridesharer Dashboard - Complete Ride</h2>
        
        <% 
            String errorMsg = request.getParameter("error");
            if (errorMsg != null && !errorMsg.equals("null") && !errorMsg.isEmpty()) {
        %>
            <div class="alert alert-danger"><%= errorMsg %></div>
        <% } %>

        <table class="table table-bordered">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/safeo_cars", "root", "");
                    PreparedStatement stmt = con.prepareStatement("SELECT * FROM ridesharers WHERE status IN ('Accepted', 'Approved')");
                    ResultSet rs = stmt.executeQuery();

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("ridesharer_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("phone") %></td>
                <td><%= rs.getString("email") %></td>
                <td>
                    <span class="badge bg-success"><%= rs.getString("status") %></span>
                </td>
                <td>
                    <form action="CompleteRideServlet" method="post">
    <input type="hidden" name="ridesharer_id" value="<%= rs.getString("id") %>">
    <button type="submit" class="btn btn-primary">Complete Ride</button>
</form>
                </td>
            </tr>
            <%
                    }
                    con.close();
                } catch (Exception e) {
            %>
                <tr><td colspan="6" class="text-center text-danger">Error: <%= e.getMessage() %></td></tr>
            <%
                }
            %>
        </table>
    </div>
</body>
</html>
